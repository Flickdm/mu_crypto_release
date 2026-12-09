import json
import lzma
import os
from contextlib import nullcontext
from pathlib import Path
import struct
import subprocess
import tempfile
import unittest
import sys
import zipfile
from io import BytesIO
from importlib.metadata import version
from unittest.mock import patch

from SbomInserter import SbomInserter

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "OneCryptoBundler"))
from OneCryptoBundler import get_file_layout, zip_bundle


class SbomInserterTests(unittest.TestCase):
    def test_github_publisher_is_workflow_repository_owner(self):
        for owner, owner_type, supplier in (
            ("microsoft", "Organization", "Organization: Microsoft Corporation"),
            ("Flickdm", "User", "Person: Flickdm"),
            ("example", "Organization", "Organization: example"),
        ):
            with self.subTest(owner=owner), patch.dict(os.environ, {
                "GITHUB_ACTIONS": "true",
                "GITHUB_REPOSITORY": f"{owner}/mu_crypto_release",
                "GITHUB_SERVER_URL": "https://github.com",
                "GITHUB_RUN_ID": "123",
                "SBOM_OWNER_TYPE": owner_type,
            }, clear=True), patch.object(
                SbomInserter, "get_commit_sha", return_value="checked-out-merge-sha"
            ), patch("SbomInserter.subprocess.check_output", return_value=""):
                metadata = SbomInserter.get_build_metadata(Path("."), "beta", "v2.0.0-Beta5")
                self.assertEqual(metadata["supplier"], supplier)
                self.assertEqual(metadata["repository"], f"https://github.com/{owner}/mu_crypto_release")
                self.assertEqual(metadata["revision"], "checked-out-merge-sha")
                self.assertEqual(metadata["release_tag"], "v2.0.0-Beta5")
                self.assertEqual(metadata["build_url"],
                                 f"https://github.com/{owner}/mu_crypto_release/actions/runs/123")

    def test_local_origin_does_not_assert_publisher_or_leak_credentials(self):
        for remote, repository in (
            ("https://github.com/microsoft/mu_crypto_release.git",
             "https://github.com/microsoft/mu_crypto_release"),
            ("git@github.com:Flickdm/mu_crypto_release.git",
             "https://github.com/Flickdm/mu_crypto_release"),
            ("ssh://git@github.com/Flickdm/mu_crypto_release.git",
             "https://github.com/Flickdm/mu_crypto_release"),
            ("https://user:password@github.com/Flickdm/mu_crypto_release.git?token=secret",
             "https://github.com/Flickdm/mu_crypto_release"),
            (r"D:\private\mu_crypto_release", "NOASSERTION"),
        ):
            result = subprocess.CompletedProcess([], 0, stdout=remote)
            with self.subTest(remote=remote), patch.dict(
                os.environ, {}, clear=True
            ), patch("SbomInserter.subprocess.run", return_value=result), patch(
                "SbomInserter.subprocess.check_output", return_value=" m OpensslPkg/Library/OpensslLib/openssl\n"
            ), patch.object(SbomInserter, "get_commit_sha", return_value="local-sha"):
                with self.assertLogs(level="WARNING") if repository == "NOASSERTION" else nullcontext():
                    metadata = SbomInserter.get_build_metadata(Path("."), "development", "")
                self.assertEqual(metadata["supplier"], "NOASSERTION")
                self.assertEqual(metadata["repository"], repository)
                self.assertEqual(metadata["tracked_changes"], "true")
                self.assertEqual(metadata["build_url"], "NOASSERTION")
                self.assertNotIn("password", json.dumps(metadata))
                self.assertNotIn("secret", json.dumps(metadata))

    def test_missing_origin_is_explicit_but_git_errors_fail(self):
        with patch.dict(os.environ, {}, clear=True), patch.object(
            SbomInserter, "get_commit_sha", return_value="local-sha"
        ), patch("SbomInserter.subprocess.check_output", return_value=""), patch(
            "SbomInserter.subprocess.run",
            return_value=subprocess.CompletedProcess([], 1, stdout=""),
        ), self.assertLogs(level="WARNING"):
            metadata = SbomInserter.get_build_metadata(Path("."), "development", "")
            self.assertEqual(metadata["repository"], "NOASSERTION")

        with patch.dict(os.environ, {}, clear=True), patch(
            "SbomInserter.subprocess.run",
            return_value=subprocess.CompletedProcess(["git"], 128, stderr="not a repository"),
        ), self.assertRaises(subprocess.CalledProcessError):
            SbomInserter.get_build_metadata(Path("."), "development", "")

    def test_serialized_warning_and_provenance_match_embedded_payload(self):
        upstream = "https://github.com/openssl/openssl"
        fork = "https://github.com/Contoso/openssl"
        for channel, supplier, warning, origin, override in (
            ("beta", "Person: Flickdm", "BETA BUILD - NOT FOR PRODUCTION USE", upstream, ""),
            ("beta", "Organization: Microsoft Corporation", "BETA BUILD - NOT FOR PRODUCTION USE", upstream, ""),
            ("development", "NOASSERTION", "DEVELOPMENT BUILD - NOT FOR PRODUCTION USE", upstream, ""),
            ("stable", "Organization: Microsoft Corporation", None, upstream, ""),
            ("beta", "Person: Flickdm", "BETA BUILD - NOT FOR PRODUCTION USE", fork, ""),
            ("beta", "Person: Flickdm", "BETA BUILD - NOT FOR PRODUCTION USE", upstream, fork),
            ("development", "NOASSERTION", "DEVELOPMENT BUILD - NOT FOR PRODUCTION USE", "NOASSERTION", ""),
        ):
            with self.subTest(channel=channel, origin=origin, override=override), tempfile.TemporaryDirectory() as tmp:
                efi = Path(tmp) / "OneCryptoBinStandaloneMm.efi"
                data = {
                    "ARCHITECTURE": "X64",
                    "TARGET": "RELEASE",
                    "GUID": "76ABA88D-9D16-49A2-AA3A-DB6112FAC5CC",
                    "EFI_NAME": efi.name,
                    "VERSION": "2.0.0",
                    "TOOL_CHAIN_TAG": "CLANGPDB",
                    "OPENSSL_SOURCE_REPOSITORY": override,
                    "BUILD_METADATA": {
                        "release_channel": channel,
                        "release_tag": "v2.0.0-OneCrypto-PQC-Beta5" if supplier != "NOASSERTION" else "NOASSERTION",
                        "supplier": supplier,
                        "repository": "https://github.com/Flickdm/mu_crypto_release" if origin != "NOASSERTION" else "NOASSERTION",
                        "revision": "actual-git-sha",
                        "tracked_changes": "true" if override else "false",
                        "build_url": "https://github.com/Flickdm/mu_crypto_release/actions/runs/123" if supplier != "NOASSERTION" else "NOASSERTION",
                    },
                }
                with patch.object(SbomInserter, "get_commit_sha", return_value="actual-git-sha"), patch.object(
                    SbomInserter, "get_openssl_version", return_value="4.0.0"
                ), patch.object(SbomInserter, "get_openssl_sha", return_value="openssl-sha"), patch.object(
                    SbomInserter, "get_openssl_branch", return_value="openssl-3.5" if origin != "NOASSERTION" else "NOASSERTION"
                ), patch.object(
                    SbomInserter, "get_git_repository", side_effect=[origin, upstream]
                ), patch.object(
                    SbomInserter, "get_tracked_changes", return_value="true" if override else "false"
                ), patch.object(
                    SbomInserter, "write_sbom_section"
                ) as insert:
                    SbomInserter.create_sbom(Path(tmp), efi, data)
                section = insert.call_args.args[1]
                _, header_size, payload_size, _, fmt, compression = struct.unpack_from("<BHIBBB", section)
                self.assertEqual((fmt, compression), (1, 2))
                embedded = lzma.decompress(section[header_size:header_size + payload_size])
                self.assertEqual(embedded, efi.with_suffix(".cdx.json").read_bytes())
                self.assertFalse(efi.with_suffix(".spdx.xml").exists())
                document = json.loads(embedded)
                self.assertEqual(document["bomFormat"], "CycloneDX")
                package = document["metadata"]["component"]
                openssl, = document["components"]
                properties = {item["name"]: item["value"] for item in package["properties"]}
                openssl_properties = {item["name"]: item["value"] for item in openssl["properties"]}
                self.assertEqual(package.get("description"), warning)
                self.assertEqual(properties["onecrypto:release-channel"], channel)
                self.assertEqual(package["manufacturer"]["name"], "Microsoft Corporation")
                self.assertEqual(package["licenses"][0]["license"]["id"], "BSD-2-Clause-Patent")
                self.assertEqual(openssl["manufacturer"]["name"], "The OpenSSL Project")
                self.assertEqual(openssl["licenses"][0]["license"]["id"], "Apache-2.0")
                self.assertNotIn("supplier", openssl)
                self.assertNotIn("description", openssl)
                self.assertEqual(openssl_properties["onecrypto:source:revision"], "openssl-sha")
                self.assertEqual(openssl_properties["onecrypto:source:declared-repository"], upstream)
                self.assertEqual(openssl_properties["onecrypto:source:repository-basis"],
                                 "explicit build argument" if override else "configured origin")
                self.assertEqual(properties["onecrypto:source:revision"], "actual-git-sha")
                if supplier == "NOASSERTION":
                    self.assertNotIn("onecrypto:source:release-tag", properties)
                else:
                    self.assertEqual(properties["onecrypto:source:release-tag"], "v2.0.0-OneCrypto-PQC-Beta5")
                self.assertEqual(properties["onecrypto:build:target"], "RELEASE")
                self.assertEqual(properties["onecrypto:source:tracked-changes"], "true" if override else "false")
                self.assertEqual(openssl_properties["onecrypto:source:tracked-changes"], "true" if override else "false")
                if origin == "NOASSERTION":
                    self.assertNotIn("externalReferences", package)
                    self.assertNotIn("externalReferences", openssl)
                    self.assertNotIn("onecrypto:source:branch", openssl_properties)
                    self.assertNotIn("onecrypto:source:configured-origin", openssl_properties)
                else:
                    self.assertEqual(openssl["externalReferences"][0]["url"],
                                     f"{override or origin}/tree/openssl-sha")
                    self.assertEqual(package["externalReferences"][0]["url"],
                                     "https://github.com/Flickdm/mu_crypto_release/tree/actual-git-sha")
                    self.assertEqual(openssl_properties["onecrypto:source:configured-origin"], origin)
                    self.assertEqual(openssl_properties["onecrypto:source:branch"], "openssl-3.5")
                if supplier == "NOASSERTION":
                    self.assertNotIn("supplier", package)
                    self.assertNotIn("authors", document["metadata"])
                    self.assertNotIn("manufacturer", document["metadata"])
                    self.assertFalse(any(ref["type"] == "build-system"
                                         for ref in package.get("externalReferences", [])))
                else:
                    name = supplier.partition(": ")[2]
                    self.assertEqual(package["supplier"], {"name": name})
                    if supplier.startswith("Person: "):
                        self.assertEqual(document["metadata"]["authors"], [{"name": name}])
                    else:
                        self.assertEqual(document["metadata"]["manufacturer"], {"name": name})
                    self.assertEqual(package["externalReferences"][-1], {
                        "type": "build-system", "url": data["BUILD_METADATA"]["build_url"],
                    })
                self.assertEqual(document["dependencies"], [{
                    "ref": package["bom-ref"], "dependsOn": [openssl["bom-ref"]],
                }])
                self.assertEqual(document["metadata"]["tools"]["components"][0]["version"], version("uswid"))
                for component in (package, openssl):
                    self.assertNotIn("hashes", component)
                    self.assertNotIn("pedigree", component)
                    self.assertNotIn("modified", component)
                    for reference in component.get("externalReferences", []):
                        self.assertNotIn("hashes", reference)

    def test_packaging_includes_matching_cyclonedx_sidecars(self):
        for arch in ("IA32", "X64", "AARCH64"):
            for target in ("DEBUG", "RELEASE"):
                with self.subTest(arch=arch, target=target), tempfile.TemporaryDirectory() as tmp:
                    layout = get_file_layout(tmp, arch, target, "CLANGPDB")
                    sidecars = [destination for _, destination in layout["BuildInfo"]
                                if destination.endswith(".cdx.json")]
                    binaries = [destination for _, destination in layout.get("OneCryptoBin", [])
                                if destination.endswith(".efi")]
                    self.assertEqual(sorted(sidecars),
                                     sorted(str(Path(name).with_suffix(".cdx.json")) for name in binaries))
                    for files in layout.values():
                        for source, _ in files:
                            path = Path(source)
                            path.parent.mkdir(parents=True, exist_ok=True)
                            path.write_bytes(b"fixture")
                    buffer = BytesIO()
                    with zipfile.ZipFile(buffer, "w") as archive:
                        zip_bundle(tmp, target, arch, "CLANGPDB", archive)
                    with zipfile.ZipFile(buffer) as archive:
                        self.assertFalse(any(name.endswith(".spdx.xml") for name in archive.namelist()))
                        for name in sidecars:
                            self.assertEqual(archive.read(f"{target}/{arch}/BuildInfo/{name}"), b"fixture")

    def test_invalid_openssl_source_override_fails_before_insertion(self):
        with patch.object(SbomInserter, "write_sbom_section") as insert:
            with self.assertLogs(level="WARNING"), self.assertRaisesRegex(ValueError, "OpenSSL source repository"):
                SbomInserter.create_sbom(Path("."), Path("driver.efi"), {
                    "OPENSSL_SOURCE_REPOSITORY": r"D:\private\openssl",
                })
            insert.assert_not_called()

    def test_openssl_branch_handles_detached_checkout_and_git_errors(self):
        for returncode, output, expected in (
            (0, "openssl-3.5\n", "openssl-3.5"),
            (1, "", "NOASSERTION"),
        ):
            with self.subTest(returncode=returncode), patch(
                "SbomInserter.subprocess.run",
                return_value=subprocess.CompletedProcess(["git"], returncode, stdout=output),
            ):
                self.assertEqual(SbomInserter.get_openssl_branch(Path(".")), expected)
        with patch(
            "SbomInserter.subprocess.run",
            return_value=subprocess.CompletedProcess(["git"], 128, stderr="not a repository"),
        ), self.assertRaises(subprocess.CalledProcessError):
            SbomInserter.get_openssl_branch(Path("."))

    def test_insertion_failure_propagates_and_cleans_up(self):
        with tempfile.TemporaryDirectory() as tmp:
            efi = Path(tmp) / "driver.efi"
            efi.write_bytes(b"fixture")
            failure = subprocess.CalledProcessError(1, ["llvm-objcopy"])
            with patch("shutil.which", return_value="llvm-objcopy"), patch(
                "SbomInserter.subprocess.check_output", side_effect=failure
            ) as objcopy, self.assertRaises(subprocess.CalledProcessError) as raised:
                SbomInserter.write_sbom_section(efi, b"sbom")
            self.assertIs(raised.exception, failure)
            section_argument = objcopy.call_args.args[0][3]
            self.assertFalse(Path(section_argument.split("=", 1)[1]).exists())


if __name__ == "__main__":
    unittest.main()
