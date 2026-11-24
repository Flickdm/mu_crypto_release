.text

.globl  mlkem_avx2_capable
.type   mlkem_avx2_capable,@function
.align  16
mlkem_avx2_capable:
        movl    OPENSSL_ia32cap_P+8(%rip),%eax
        andl    $32,%eax
        .byte   0xf3,0xc3
.Lmlkem_avx2_capable_end:
.size   mlkem_avx2_capable, .-mlkem_avx2_capable

.globl  mlkem_ntt_avx2
.type   mlkem_ntt_avx2,@function
.align  32
mlkem_ntt_avx2:
        vpbroadcastw    .Lmlkem_q(%rip),%ymm4
        vmovdqu 0(%rdi),%ymm0
        vmovdqu 256(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_1(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_1+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,0(%rdi)
        vmovdqu %ymm0,256(%rdi)
        vmovdqu 32(%rdi),%ymm0
        vmovdqu 288(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_1(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_1+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,32(%rdi)
        vmovdqu %ymm0,288(%rdi)
        vmovdqu 64(%rdi),%ymm0
        vmovdqu 320(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_1(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_1+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,64(%rdi)
        vmovdqu %ymm0,320(%rdi)
        vmovdqu 96(%rdi),%ymm0
        vmovdqu 352(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_1(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_1+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,96(%rdi)
        vmovdqu %ymm0,352(%rdi)
        vmovdqu 128(%rdi),%ymm0
        vmovdqu 384(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_1(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_1+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,128(%rdi)
        vmovdqu %ymm0,384(%rdi)
        vmovdqu 160(%rdi),%ymm0
        vmovdqu 416(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_1(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_1+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,160(%rdi)
        vmovdqu %ymm0,416(%rdi)
        vmovdqu 192(%rdi),%ymm0
        vmovdqu 448(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_1(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_1+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,192(%rdi)
        vmovdqu %ymm0,448(%rdi)
        vmovdqu 224(%rdi),%ymm0
        vmovdqu 480(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_1(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_1+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,224(%rdi)
        vmovdqu %ymm0,480(%rdi)
        vmovdqu 0(%rdi),%ymm0
        vmovdqu 128(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_2(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_2+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,0(%rdi)
        vmovdqu %ymm0,128(%rdi)
        vmovdqu 32(%rdi),%ymm0
        vmovdqu 160(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_2(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_2+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,32(%rdi)
        vmovdqu %ymm0,160(%rdi)
        vmovdqu 64(%rdi),%ymm0
        vmovdqu 192(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_2(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_2+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,64(%rdi)
        vmovdqu %ymm0,192(%rdi)
        vmovdqu 96(%rdi),%ymm0
        vmovdqu 224(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_2(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_2+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,96(%rdi)
        vmovdqu %ymm0,224(%rdi)
        vmovdqu 256(%rdi),%ymm0
        vmovdqu 384(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_3(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_3+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,256(%rdi)
        vmovdqu %ymm0,384(%rdi)
        vmovdqu 288(%rdi),%ymm0
        vmovdqu 416(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_3(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_3+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,288(%rdi)
        vmovdqu %ymm0,416(%rdi)
        vmovdqu 320(%rdi),%ymm0
        vmovdqu 448(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_3(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_3+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,320(%rdi)
        vmovdqu %ymm0,448(%rdi)
        vmovdqu 352(%rdi),%ymm0
        vmovdqu 480(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_3(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_3+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,352(%rdi)
        vmovdqu %ymm0,480(%rdi)
        vmovdqu 0(%rdi),%ymm0
        vmovdqu 64(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_4(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_4+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,0(%rdi)
        vmovdqu %ymm0,64(%rdi)
        vmovdqu 32(%rdi),%ymm0
        vmovdqu 96(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_4(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_4+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,32(%rdi)
        vmovdqu %ymm0,96(%rdi)
        vmovdqu 128(%rdi),%ymm0
        vmovdqu 192(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_5(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_5+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,128(%rdi)
        vmovdqu %ymm0,192(%rdi)
        vmovdqu 160(%rdi),%ymm0
        vmovdqu 224(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_5(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_5+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,160(%rdi)
        vmovdqu %ymm0,224(%rdi)
        vmovdqu 256(%rdi),%ymm0
        vmovdqu 320(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_6(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_6+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,256(%rdi)
        vmovdqu %ymm0,320(%rdi)
        vmovdqu 288(%rdi),%ymm0
        vmovdqu 352(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_6(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_6+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,288(%rdi)
        vmovdqu %ymm0,352(%rdi)
        vmovdqu 384(%rdi),%ymm0
        vmovdqu 448(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_7(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_7+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,384(%rdi)
        vmovdqu %ymm0,448(%rdi)
        vmovdqu 416(%rdi),%ymm0
        vmovdqu 480(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_7(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_7+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,416(%rdi)
        vmovdqu %ymm0,480(%rdi)
        vmovdqu 0(%rdi),%ymm0
        vmovdqu 32(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_8(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_8+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,0(%rdi)
        vmovdqu %ymm0,32(%rdi)
        vmovdqu 64(%rdi),%ymm0
        vmovdqu 96(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_9(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_9+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,64(%rdi)
        vmovdqu %ymm0,96(%rdi)
        vmovdqu 128(%rdi),%ymm0
        vmovdqu 160(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_10(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_10+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,128(%rdi)
        vmovdqu %ymm0,160(%rdi)
        vmovdqu 192(%rdi),%ymm0
        vmovdqu 224(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_11(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_11+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,192(%rdi)
        vmovdqu %ymm0,224(%rdi)
        vmovdqu 256(%rdi),%ymm0
        vmovdqu 288(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_12(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_12+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,256(%rdi)
        vmovdqu %ymm0,288(%rdi)
        vmovdqu 320(%rdi),%ymm0
        vmovdqu 352(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_13(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_13+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,320(%rdi)
        vmovdqu %ymm0,352(%rdi)
        vmovdqu 384(%rdi),%ymm0
        vmovdqu 416(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_14(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_14+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,384(%rdi)
        vmovdqu %ymm0,416(%rdi)
        vmovdqu 448(%rdi),%ymm0
        vmovdqu 480(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_root_15(%rip),%ymm2
        vpbroadcastw    .Lmlkem_root_15+2(%rip),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vmovdqu %ymm5,448(%rdi)
        vmovdqu %ymm0,480(%rdi)
        leaq    .Lmlkem_zetas_8(%rip),%rdx
        xorl    %eax,%eax
.Lmlkem_stage_8:
        vmovdqu (%rdi,%rax,1),%ymm0
        vperm2i128      $0x11,%ymm0,%ymm0,%ymm1
        vperm2i128      $0x00,%ymm0,%ymm0,%ymm0
        vmovdqu (%rdx,%rax,1),%ymm2
        vmovdqu 512(%rdx,%rax,1),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vperm2i128      $0x20,%ymm0,%ymm5,%ymm1
        vmovdqu %ymm1,(%rdi,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_stage_8
        leaq    .Lmlkem_zetas_4(%rip),%rdx
        xorl    %eax,%eax
.Lmlkem_stage_4:
        vmovdqu (%rdi,%rax,1),%ymm0
        vpshufd $0xee,%ymm0,%ymm1
        vpshufd $0x44,%ymm0,%ymm0
        vmovdqu (%rdx,%rax,1),%ymm2
        vmovdqu 512(%rdx,%rax,1),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpblendd        $0xcc,%ymm0,%ymm5,%ymm1
        vmovdqu %ymm1,(%rdi,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_stage_4
        leaq    .Lmlkem_zetas_2(%rip),%rdx
        xorl    %eax,%eax
.Lmlkem_stage_2:
        vmovdqu (%rdi,%rax,1),%ymm0
        vpshufd $0xf5,%ymm0,%ymm1
        vpshufd $0xa0,%ymm0,%ymm0
        vmovdqu (%rdx,%rax,1),%ymm2
        vmovdqu 512(%rdx,%rax,1),%ymm3
        vpmulhuw        %ymm3,%ymm1,%ymm5
        vpmullw %ymm2,%ymm1,%ymm1
        vpmullw %ymm4,%ymm5,%ymm5
        vpsubw  %ymm5,%ymm1,%ymm1
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpaddw  %ymm4,%ymm0,%ymm0
        vpblendd        $0xaa,%ymm0,%ymm5,%ymm1
        vmovdqu %ymm1,(%rdi,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_stage_2
        vpbroadcastw    .Lmlkem_barrett(%rip),%ymm2
        xorl    %eax,%eax
.Lmlkem_forward_reduce:
        vmovdqu (%rdi,%rax,1),%ymm0
        vpmulhuw        %ymm2,%ymm0,%ymm1
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vpsubw  %ymm4,%ymm0,%ymm1
        vpminuw %ymm1,%ymm0,%ymm0
        vmovdqu %ymm0,(%rdi,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_forward_reduce
        xorq    %rdi,%rdi
        vzeroall
        .byte   0xf3,0xc3
.Lmlkem_ntt_avx2_end:
.size   mlkem_ntt_avx2, .-mlkem_ntt_avx2
.globl  mlkem_inverse_ntt_avx2
.type   mlkem_inverse_ntt_avx2,@function
.align  32
mlkem_inverse_ntt_avx2:
        vpbroadcastw    .Lmlkem_q(%rip),%ymm4
        vpbroadcastw    .Lmlkem_q(%rip),%ymm6
        leaq    .Lmlkem_invzetas_2(%rip),%rdx
        xorl    %eax,%eax
.Lmlkem_invstage_2:
        vmovdqu (%rdi,%rax,1),%ymm0
        vpshufd $0xf5,%ymm0,%ymm1
        vpshufd $0xa0,%ymm0,%ymm0
        vmovdqu (%rdx,%rax,1),%ymm2
        vmovdqu 512(%rdx,%rax,1),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vpblendd        $0xaa,%ymm0,%ymm5,%ymm1
        vmovdqu %ymm1,(%rdi,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_invstage_2
        vpbroadcastw    .Lmlkem_twice_q(%rip),%ymm6
        leaq    .Lmlkem_invzetas_4(%rip),%rdx
        xorl    %eax,%eax
.Lmlkem_invstage_4:
        vmovdqu (%rdi,%rax,1),%ymm0
        vpshufd $0xee,%ymm0,%ymm1
        vpshufd $0x44,%ymm0,%ymm0
        vmovdqu (%rdx,%rax,1),%ymm2
        vmovdqu 512(%rdx,%rax,1),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vpblendd        $0xcc,%ymm0,%ymm5,%ymm1
        vmovdqu %ymm1,(%rdi,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_invstage_4
        vpbroadcastw    .Lmlkem_four_q(%rip),%ymm6
        leaq    .Lmlkem_invzetas_8(%rip),%rdx
        xorl    %eax,%eax
.Lmlkem_invstage_8:
        vmovdqu (%rdi,%rax,1),%ymm0
        vperm2i128      $0x11,%ymm0,%ymm0,%ymm1
        vperm2i128      $0x00,%ymm0,%ymm0,%ymm0
        vmovdqu (%rdx,%rax,1),%ymm2
        vmovdqu 512(%rdx,%rax,1),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vperm2i128      $0x20,%ymm0,%ymm5,%ymm1
        vmovdqu %ymm1,(%rdi,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_invstage_8
        vpbroadcastw    .Lmlkem_barrett(%rip),%ymm2
        xorl    %eax,%eax
.Lmlkem_inverse_reduce:
        vmovdqu (%rdi,%rax,1),%ymm0
        vpmulhuw        %ymm2,%ymm0,%ymm1
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vpsubw  %ymm4,%ymm0,%ymm1
        vpminuw %ymm1,%ymm0,%ymm0
        vmovdqu %ymm0,(%rdi,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_inverse_reduce
        vpbroadcastw    .Lmlkem_q(%rip),%ymm6
        vmovdqu 0(%rdi),%ymm0
        vmovdqu 32(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_113(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_113+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,0(%rdi)
        vmovdqu %ymm0,32(%rdi)
        vmovdqu 64(%rdi),%ymm0
        vmovdqu 96(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_114(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_114+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,64(%rdi)
        vmovdqu %ymm0,96(%rdi)
        vmovdqu 128(%rdi),%ymm0
        vmovdqu 160(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_115(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_115+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,128(%rdi)
        vmovdqu %ymm0,160(%rdi)
        vmovdqu 192(%rdi),%ymm0
        vmovdqu 224(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_116(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_116+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,192(%rdi)
        vmovdqu %ymm0,224(%rdi)
        vmovdqu 256(%rdi),%ymm0
        vmovdqu 288(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_117(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_117+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,256(%rdi)
        vmovdqu %ymm0,288(%rdi)
        vmovdqu 320(%rdi),%ymm0
        vmovdqu 352(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_118(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_118+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,320(%rdi)
        vmovdqu %ymm0,352(%rdi)
        vmovdqu 384(%rdi),%ymm0
        vmovdqu 416(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_119(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_119+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,384(%rdi)
        vmovdqu %ymm0,416(%rdi)
        vmovdqu 448(%rdi),%ymm0
        vmovdqu 480(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_120(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_120+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,448(%rdi)
        vmovdqu %ymm0,480(%rdi)
        vpbroadcastw    .Lmlkem_twice_q(%rip),%ymm6
        vmovdqu 0(%rdi),%ymm0
        vmovdqu 64(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_121(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_121+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,0(%rdi)
        vmovdqu %ymm0,64(%rdi)
        vmovdqu 32(%rdi),%ymm0
        vmovdqu 96(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_121(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_121+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,32(%rdi)
        vmovdqu %ymm0,96(%rdi)
        vmovdqu 128(%rdi),%ymm0
        vmovdqu 192(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_122(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_122+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,128(%rdi)
        vmovdqu %ymm0,192(%rdi)
        vmovdqu 160(%rdi),%ymm0
        vmovdqu 224(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_122(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_122+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,160(%rdi)
        vmovdqu %ymm0,224(%rdi)
        vmovdqu 256(%rdi),%ymm0
        vmovdqu 320(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_123(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_123+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,256(%rdi)
        vmovdqu %ymm0,320(%rdi)
        vmovdqu 288(%rdi),%ymm0
        vmovdqu 352(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_123(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_123+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,288(%rdi)
        vmovdqu %ymm0,352(%rdi)
        vmovdqu 384(%rdi),%ymm0
        vmovdqu 448(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_124(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_124+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,384(%rdi)
        vmovdqu %ymm0,448(%rdi)
        vmovdqu 416(%rdi),%ymm0
        vmovdqu 480(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_124(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_124+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,416(%rdi)
        vmovdqu %ymm0,480(%rdi)
        vpbroadcastw    .Lmlkem_four_q(%rip),%ymm6
        vmovdqu 0(%rdi),%ymm0
        vmovdqu 128(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_125(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_125+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,0(%rdi)
        vmovdqu %ymm0,128(%rdi)
        vmovdqu 32(%rdi),%ymm0
        vmovdqu 160(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_125(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_125+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,32(%rdi)
        vmovdqu %ymm0,160(%rdi)
        vmovdqu 64(%rdi),%ymm0
        vmovdqu 192(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_125(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_125+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,64(%rdi)
        vmovdqu %ymm0,192(%rdi)
        vmovdqu 96(%rdi),%ymm0
        vmovdqu 224(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_125(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_125+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,96(%rdi)
        vmovdqu %ymm0,224(%rdi)
        vmovdqu 256(%rdi),%ymm0
        vmovdqu 384(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_126(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_126+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,256(%rdi)
        vmovdqu %ymm0,384(%rdi)
        vmovdqu 288(%rdi),%ymm0
        vmovdqu 416(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_126(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_126+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,288(%rdi)
        vmovdqu %ymm0,416(%rdi)
        vmovdqu 320(%rdi),%ymm0
        vmovdqu 448(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_126(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_126+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,320(%rdi)
        vmovdqu %ymm0,448(%rdi)
        vmovdqu 352(%rdi),%ymm0
        vmovdqu 480(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_126(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_126+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,352(%rdi)
        vmovdqu %ymm0,480(%rdi)
        vpbroadcastw    .Lmlkem_eight_q(%rip),%ymm6
        vmovdqu 0(%rdi),%ymm0
        vmovdqu 256(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_127(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_127+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,0(%rdi)
        vmovdqu %ymm0,256(%rdi)
        vmovdqu 32(%rdi),%ymm0
        vmovdqu 288(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_127(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_127+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,32(%rdi)
        vmovdqu %ymm0,288(%rdi)
        vmovdqu 64(%rdi),%ymm0
        vmovdqu 320(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_127(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_127+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,64(%rdi)
        vmovdqu %ymm0,320(%rdi)
        vmovdqu 96(%rdi),%ymm0
        vmovdqu 352(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_127(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_127+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,96(%rdi)
        vmovdqu %ymm0,352(%rdi)
        vmovdqu 128(%rdi),%ymm0
        vmovdqu 384(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_127(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_127+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,128(%rdi)
        vmovdqu %ymm0,384(%rdi)
        vmovdqu 160(%rdi),%ymm0
        vmovdqu 416(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_127(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_127+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,160(%rdi)
        vmovdqu %ymm0,416(%rdi)
        vmovdqu 192(%rdi),%ymm0
        vmovdqu 448(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_127(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_127+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,192(%rdi)
        vmovdqu %ymm0,448(%rdi)
        vmovdqu 224(%rdi),%ymm0
        vmovdqu 480(%rdi),%ymm1
        vpbroadcastw    .Lmlkem_invroot_127(%rip),%ymm2
        vpbroadcastw    .Lmlkem_invroot_127+2(%rip),%ymm3
        vpaddw  %ymm1,%ymm0,%ymm5
        vpsubw  %ymm1,%ymm0,%ymm0
        vpaddw  %ymm6,%ymm0,%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vmovdqu %ymm5,224(%rdi)
        vmovdqu %ymm0,480(%rdi)
        vpbroadcastw    .Lmlkem_inverse_degree(%rip),%ymm2
        vpbroadcastw    .Lmlkem_inverse_degree+2(%rip),%ymm3
        xorl    %eax,%eax
.Lmlkem_inverse_scale:
        vmovdqu (%rdi,%rax,1),%ymm0
        vpmulhuw        %ymm3,%ymm0,%ymm1
        vpmullw %ymm2,%ymm0,%ymm0
        vpmullw %ymm4,%ymm1,%ymm1
        vpsubw  %ymm1,%ymm0,%ymm0
        vpsubw  %ymm4,%ymm0,%ymm1
        vpminuw %ymm1,%ymm0,%ymm0
        vmovdqu %ymm0,(%rdi,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_inverse_scale
        xorq    %rdi,%rdi
        vzeroall
        .byte   0xf3,0xc3
.Lmlkem_inverse_ntt_avx2_end:
.size   mlkem_inverse_ntt_avx2, .-mlkem_inverse_ntt_avx2
.globl  mlkem_basemul_acc_avx2
.type   mlkem_basemul_acc_avx2,@function
.align  32
mlkem_basemul_acc_avx2:
        movq    %rdi,%r10
        movq    %rsi,%r11
        movq    %rdx,%r8
        movl    %ecx,%r9d
        leaq    .Lmlkem_modroots(%rip),%rdx
        xorl    %eax,%eax
.Lmlkem_basemul_acc_avx2_block:
        vpxor   %ymm0,%ymm0,%ymm0
        vpxor   %ymm1,%ymm1,%ymm1
        movl    %r9d,%ecx
.Lmlkem_basemul_acc_avx2_rank:
        vmovdqu (%r11,%rax,1),%ymm2
        vmovdqu (%r8,%rax,1),%ymm3
        vmovdqu (%rdx,%rax,2),%ymm4
        vpmullw %ymm2,%ymm4,%ymm4
        vmovdqu 32(%rdx,%rax,2),%ymm5
        vpmulhuw        %ymm2,%ymm5,%ymm5
        vpmullw .Lmlkem_vec_q(%rip),%ymm5,%ymm5
        vpsubw  %ymm5,%ymm4,%ymm4
        vpmaddwd        %ymm3,%ymm4,%ymm5
        vpaddd  %ymm5,%ymm0,%ymm0
        vpshufb .Lmlkem_swap_pairs(%rip),%ymm3,%ymm5
        vpmaddwd        %ymm5,%ymm2,%ymm5
        vpaddd  %ymm5,%ymm1,%ymm1
        addq    $512,%r11
        addq    $512,%r8
        decl    %ecx
        jnz     .Lmlkem_basemul_acc_avx2_rank
        movl    %r9d,%ecx
        shlq    $9,%rcx
        subq    %rcx,%r11
        subq    %rcx,%r8

        vpmulld .Lmlkem_vec_qinv(%rip),%ymm0,%ymm4
        vpand   .Lmlkem_vec_mask16(%rip),%ymm4,%ymm4
        vpmulld .Lmlkem_vec_q32(%rip),%ymm4,%ymm4
        vpaddd  %ymm4,%ymm0,%ymm0
        vpsrld  $16,%ymm0,%ymm0
        vpsubd  .Lmlkem_vec_q32(%rip),%ymm0,%ymm4
        vpminud %ymm4,%ymm0,%ymm0

        vpmulld .Lmlkem_vec_qinv(%rip),%ymm1,%ymm4
        vpand   .Lmlkem_vec_mask16(%rip),%ymm4,%ymm4
        vpmulld .Lmlkem_vec_q32(%rip),%ymm4,%ymm4
        vpaddd  %ymm4,%ymm1,%ymm1
        vpsrld  $16,%ymm1,%ymm1
        vpsubd  .Lmlkem_vec_q32(%rip),%ymm1,%ymm4
        vpminud %ymm4,%ymm1,%ymm1

        vpackusdw       %ymm1,%ymm0,%ymm2
        vpshufb .Lmlkem_interleave(%rip),%ymm2,%ymm2
        vpmulhuw        .Lmlkem_vec_r_shoup(%rip),%ymm2,%ymm3
        vpmullw .Lmlkem_vec_r(%rip),%ymm2,%ymm2
        vpmullw .Lmlkem_vec_q(%rip),%ymm3,%ymm3
        vpsubw  %ymm3,%ymm2,%ymm2
        vpsubw  .Lmlkem_vec_q(%rip),%ymm2,%ymm3
        vpminuw %ymm3,%ymm2,%ymm2
        vmovdqu %ymm2,(%r10,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_basemul_acc_avx2_block
        xorq    %r8,%r8
        xorq    %r10,%r10
        xorq    %r11,%r11
        xorq    %rdx,%rdx
        xorq    %rdi,%rdi
        xorq    %rsi,%rsi
        vzeroall
        .byte   0xf3,0xc3
.Lmlkem_basemul_acc_avx2_end:
.size   mlkem_basemul_acc_avx2, .-mlkem_basemul_acc_avx2
.globl  mlkem_basemul_acc_transpose_add_avx2
.type   mlkem_basemul_acc_transpose_add_avx2,@function
.align  32
mlkem_basemul_acc_transpose_add_avx2:
        movq    %rdi,%r10
        movq    %rsi,%r11
        movq    %rdx,%r8
        movl    %ecx,%r9d
        movl    %r9d,%r9d
        shlq    $9,%r9
        leaq    .Lmlkem_modroots(%rip),%rdx
        xorl    %eax,%eax
.Lmlkem_basemul_acc_transpose_add_avx2_block:
        vpxor   %ymm0,%ymm0,%ymm0
        vpxor   %ymm1,%ymm1,%ymm1
        movq    %r9,%rcx
        shrq    $9,%rcx
.Lmlkem_basemul_acc_transpose_add_avx2_rank:
        vmovdqu (%r11,%rax,1),%ymm2
        vmovdqu (%r8,%rax,1),%ymm3
        vmovdqu (%rdx,%rax,2),%ymm4
        vpmullw %ymm2,%ymm4,%ymm4
        vmovdqu 32(%rdx,%rax,2),%ymm5
        vpmulhuw        %ymm2,%ymm5,%ymm5
        vpmullw .Lmlkem_vec_q(%rip),%ymm5,%ymm5
        vpsubw  %ymm5,%ymm4,%ymm4
        vpmaddwd        %ymm3,%ymm4,%ymm5
        vpaddd  %ymm5,%ymm0,%ymm0
        vpshufb .Lmlkem_swap_pairs(%rip),%ymm3,%ymm5
        vpmaddwd        %ymm5,%ymm2,%ymm5
        vpaddd  %ymm5,%ymm1,%ymm1
        addq    %r9,%r11
        addq    $512,%r8
        decl    %ecx
        jnz     .Lmlkem_basemul_acc_transpose_add_avx2_rank
        movq    %r9,%rcx
        shrq    $9,%rcx
        imulq   %r9,%rcx
        subq    %rcx,%r11
        subq    %r9,%r8

        vpmulld .Lmlkem_vec_qinv(%rip),%ymm0,%ymm4
        vpand   .Lmlkem_vec_mask16(%rip),%ymm4,%ymm4
        vpmulld .Lmlkem_vec_q32(%rip),%ymm4,%ymm4
        vpaddd  %ymm4,%ymm0,%ymm0
        vpsrld  $16,%ymm0,%ymm0
        vpsubd  .Lmlkem_vec_q32(%rip),%ymm0,%ymm4
        vpminud %ymm4,%ymm0,%ymm0

        vpmulld .Lmlkem_vec_qinv(%rip),%ymm1,%ymm4
        vpand   .Lmlkem_vec_mask16(%rip),%ymm4,%ymm4
        vpmulld .Lmlkem_vec_q32(%rip),%ymm4,%ymm4
        vpaddd  %ymm4,%ymm1,%ymm1
        vpsrld  $16,%ymm1,%ymm1
        vpsubd  .Lmlkem_vec_q32(%rip),%ymm1,%ymm4
        vpminud %ymm4,%ymm1,%ymm1

        vpackusdw       %ymm1,%ymm0,%ymm2
        vpshufb .Lmlkem_interleave(%rip),%ymm2,%ymm2
        vpmulhuw        .Lmlkem_vec_r_shoup(%rip),%ymm2,%ymm3
        vpmullw .Lmlkem_vec_r(%rip),%ymm2,%ymm2
        vpmullw .Lmlkem_vec_q(%rip),%ymm3,%ymm3
        vpsubw  %ymm3,%ymm2,%ymm2
        vpsubw  .Lmlkem_vec_q(%rip),%ymm2,%ymm3
        vpminuw %ymm3,%ymm2,%ymm2
        vmovdqu (%r10,%rax,1),%ymm3
        vpaddw  %ymm3,%ymm2,%ymm2
        vpsubw  .Lmlkem_vec_q(%rip),%ymm2,%ymm3
        vpminuw %ymm3,%ymm2,%ymm2
        vmovdqu %ymm2,(%r10,%rax,1)
        addq    $32,%rax
        cmpq    $512,%rax
        jb      .Lmlkem_basemul_acc_transpose_add_avx2_block
        xorq    %r8,%r8
        xorq    %r10,%r10
        xorq    %r11,%r11
        xorq    %rdx,%rdx
        xorq    %rdi,%rdi
        xorq    %rsi,%rsi
        vzeroall
        .byte   0xf3,0xc3
.Lmlkem_basemul_acc_transpose_add_avx2_end:
.size   mlkem_basemul_acc_transpose_add_avx2, .-mlkem_basemul_acc_transpose_add_avx2

.section        .rodata
.align  32
.Lmlkem_q:
.long   3329
.Lmlkem_twice_q:
.long   6658
.Lmlkem_four_q:
.long   13316
.Lmlkem_eight_q:
.long   26632
.Lmlkem_barrett:
.long   19
.Lmlkem_inverse_degree:
.long   4261416167
.Lmlkem_root_1:
.long   2230650561
.Lmlkem_root_2:
.long   3328576020
.Lmlkem_root_3:
.long   4243328217
.Lmlkem_root_4:
.long   3408595538
.Lmlkem_root_5:
.long   812778102
.Lmlkem_root_6:
.long   2447443817
.Lmlkem_root_7:
.long   1094058832
.Lmlkem_root_8:
.long   1370096678
.Lmlkem_root_9:
.long   2475820927
.Lmlkem_root_10:
.long   248971457
.Lmlkem_root_11:
.long   1028260637
.Lmlkem_root_12:
.long   3594390242
.Lmlkem_root_13:
.long   4205907132
.Lmlkem_root_14:
.long   734069305
.Lmlkem_root_15:
.long   2252605138
.Lmlkem_invroot_113:
.long   2042299951
.Lmlkem_invroot_114:
.long   3560835784
.Lmlkem_invroot_115:
.long   88997957
.Lmlkem_invroot_116:
.long   700514847
.Lmlkem_invroot_117:
.long   3266644452
.Lmlkem_invroot_118:
.long   4045933632
.Lmlkem_invroot_119:
.long   1819084162
.Lmlkem_invroot_120:
.long   2924808411
.Lmlkem_invroot_121:
.long   3200846257
.Lmlkem_invroot_122:
.long   1847461272
.Lmlkem_invroot_123:
.long   3482126987
.Lmlkem_invroot_124:
.long   886309551
.Lmlkem_invroot_125:
.long   51576872
.Lmlkem_invroot_126:
.long   966329069
.Lmlkem_invroot_127:
.long   2064254528
.align  32
.Lmlkem_zetas_8:
.long   19398952, 19398952, 19398952, 19398952, 19398952, 19398952, 19398952, 19398952
.long   160369039, 160369039, 160369039, 160369039, 160369039, 160369039, 160369039, 160369039
.long   87754043, 87754043, 87754043, 87754043, 87754043, 87754043, 87754043, 87754043
.long   96732612, 96732612, 96732612, 96732612, 96732612, 96732612, 96732612, 96732612
.long   199625702, 199625702, 199625702, 199625702, 199625702, 199625702, 199625702, 199625702
.long   3670072, 3670072, 3670072, 3670072, 3670072, 3670072, 3670072, 3670072
.long   146802880, 146802880, 146802880, 146802880, 146802880, 146802880, 146802880, 146802880
.long   87360821, 87360821, 87360821, 87360821, 87360821, 87360821, 87360821, 87360821
.long   93455762, 93455762, 93455762, 93455762, 93455762, 93455762, 93455762, 93455762
.long   137234478, 137234478, 137234478, 137234478, 137234478, 137234478, 137234478, 137234478
.long   35062295, 35062295, 35062295, 35062295, 35062295, 35062295, 35062295, 35062295
.long   188877634, 188877634, 188877634, 188877634, 188877634, 188877634, 188877634, 188877634
.long   156830041, 156830041, 156830041, 156830041, 156830041, 156830041, 156830041, 156830041
.long   188681023, 188681023, 188681023, 188681023, 188681023, 188681023, 188681023, 188681023
.long   129370038, 129370038, 129370038, 129370038, 129370038, 129370038, 129370038, 129370038
.long   53805877, 53805877, 53805877, 53805877, 53805877, 53805877, 53805877, 53805877
.long   381884099, 381884099, 381884099, 381884099, 381884099, 381884099, 381884099, 381884099
.long   3157048364, 3157048364, 3157048364, 3157048364, 3157048364, 3157048364, 3157048364, 3157048364
.long   1727555320, 1727555320, 1727555320, 1727555320, 1727555320, 1727555320, 1727555320, 1727555320
.long   1904308609, 1904308609, 1904308609, 1904308609, 1904308609, 1904308609, 1904308609, 1904308609
.long   3929860668, 3929860668, 3929860668, 3929860668, 3929860668, 3929860668, 3929860668, 3929860668
.long   72221774, 72221774, 72221774, 72221774, 72221774, 72221774, 72221774, 72221774
.long   2889985089, 2889985089, 2889985089, 2889985089, 2889985089, 2889985089, 2889985089, 2889985089
.long   1719756417, 1719756417, 1719756417, 1719756417, 1719756417, 1719756417, 1719756417, 1719756417
.long   1839754664, 1839754664, 1839754664, 1839754664, 1839754664, 1839754664, 1839754664, 1839754664
.long   2701631751, 2701631751, 2701631751, 2701631751, 2701631751, 2701631751, 2701631751, 2701631751
.long   690235684, 690235684, 690235684, 690235684, 690235684, 690235684, 690235684, 690235684
.long   3718307232, 3718307232, 3718307232, 3718307232, 3718307232, 3718307232, 3718307232, 3718307232
.long   3087382533, 3087382533, 3087382533, 3087382533, 3087382533, 3087382533, 3087382533, 3087382533
.long   3714440549, 3714440549, 3714440549, 3714440549, 3714440549, 3714440549, 3714440549, 3714440549
.long   2546767820, 2546767820, 2546767820, 2546767820, 2546767820, 2546767820, 2546767820, 2546767820
.long   1059208994, 1059208994, 1059208994, 1059208994, 1059208994, 1059208994, 1059208994, 1059208994
.align  32
.Lmlkem_zetas_4:
.long   18940193, 18940193, 18940193, 18940193, 21692747, 21692747, 21692747, 21692747
.long   213191861, 213191861, 213191861, 213191861, 115082972, 115082972, 115082972, 115082972
.long   78447789, 78447789, 78447789, 78447789, 150997248, 150997248, 150997248, 150997248
.long   149227749, 149227749, 149227749, 149227749, 134678535, 134678535, 134678535, 134678535
.long   42599050, 42599050, 42599050, 42599050, 129566649, 129566649, 129566649, 129566649
.long   164694481, 164694481, 164694481, 164694481, 41419384, 41419384, 41419384, 41419384
.long   187763505, 187763505, 187763505, 187763505, 2162721, 2162721, 2162721, 2162721
.long   86508840, 86508840, 86508840, 86508840, 125503355, 125503355, 125503355, 125503355
.long   151980303, 151980303, 151980303, 151980303, 94045595, 94045595, 94045595, 94045595
.long   52888359, 52888359, 52888359, 52888359, 29622724, 29622724, 29622724, 29622724
.long   94242206, 94242206, 94242206, 94242206, 187960116, 187960116, 187960116, 187960116
.long   100533758, 100533758, 100533758, 100533758, 157419874, 157419874, 157419874, 157419874
.long   173476439, 173476439, 173476439, 173476439, 171510329, 171510329, 171510329, 171510329
.long   97060297, 97060297, 97060297, 97060297, 42467976, 42467976, 42467976, 42467976
.long   162138538, 162138538, 162138538, 162138538, 203820070, 203820070, 203820070, 203820070
.long   80413899, 80413899, 80413899, 80413899, 59638670, 59638670, 59638670, 59638670
.long   372839993, 372839993, 372839993, 372839993, 427039092, 427039092, 427039092, 427039092
.long   4196923943, 4196923943, 4196923943, 4196923943, 2265548553, 2265548553, 2265548553, 2265548553
.long   1544313868, 1544313868, 1544313868, 1544313868, 2972561709, 2972561709, 2972561709, 2972561709
.long   2937696025, 2937696025, 2937696025, 2937696025, 2651299335, 2651299335, 2651299335, 2651299335
.long   838611452, 838611452, 838611452, 838611452, 2550634503, 2550634503, 2550634503, 2550634503
.long   3242180927, 3242180927, 3242180927, 3242180927, 815345817, 815345817, 815345817, 815345817
.long   3696352337, 3696352337, 3696352337, 3696352337, 42533513, 42533513, 42533513, 42533513
.long   1703044482, 1703044482, 1703044482, 1703044482, 2470679363, 2470679363, 2470679363, 2470679363
.long   2991895124, 2991895124, 2991895124, 2991895124, 1851354713, 1851354713, 1851354713, 1851354713
.long   1041120782, 1041120782, 1041120782, 1041120782, 583148226, 583148226, 583148226, 583148226
.long   1855286933, 1855286933, 1855286933, 1855286933, 3700219020, 3700219020, 3700219020, 3700219020
.long   1979086326, 1979086326, 1979086326, 1979086326, 3098982582, 3098982582, 3098982582, 3098982582
.long   3415067533, 3415067533, 3415067533, 3415067533, 3376400703, 3376400703, 3376400703, 3376400703
.long   1910731235, 1910731235, 1910731235, 1910731235, 835989972, 835989972, 835989972, 835989972
.long   3191914048, 3191914048, 3191914048, 3191914048, 4012437288, 4012437288, 4012437288, 4012437288
.long   1583046235, 1583046235, 1583046235, 1583046235, 1174029818, 1174029818, 1174029818, 1174029818
.align  32
.Lmlkem_zetas_2:
.long   1114129, 1114129, 180947657, 180947657, 38208071, 38208071, 173607513, 173607513
.long   107284069, 107284069, 47383251, 47383251, 149948656, 149948656, 72090700, 72090700
.long   92341633, 92341633, 174459494, 174459494, 215026897, 215026897, 15270121, 15270121
.long   49545972, 49545972, 141297772, 141297772, 197594055, 197594055, 199887850, 199887850
.long   111609511, 111609511, 108201587, 108201587, 182782693, 182782693, 117245693, 117245693
.long   121046839, 121046839, 62391224, 62391224, 95749557, 95749557, 176097919, 176097919
.long   61539243, 61539243, 151259396, 151259396, 159713669, 159713669, 156502356, 156502356
.long   48038621, 48038621, 153159969, 153159969, 17563916, 17563916, 42009217, 42009217
.long   103810608, 103810608, 150604026, 150604026, 133498869, 133498869, 211029140, 211029140
.long   24576375, 24576375, 167053813, 167053813, 136972330, 136972330, 107808365, 107808365
.long   69665831, 69665831, 20906303, 20906303, 181734101, 181734101, 49611509, 49611509
.long   137562163, 137562163, 36766257, 36766257, 161614242, 161614242, 170002978, 170002978
.long   183765748, 183765748, 71566404, 71566404, 26411411, 26411411, 67240962, 67240962
.long   74908791, 74908791, 140904550, 140904550, 181865175, 181865175, 58065782, 58065782
.long   112854714, 112854714, 79430844, 79430844, 122816338, 122816338, 67437573, 67437573
.long   138283070, 138283070, 192351095, 192351095, 58000245, 58000245, 141166698, 141166698
.long   21889358, 21889358, 3562198098, 3562198098, 752168149, 752168149, 3417689013, 3417689013
.long   2111995362, 2111995362, 932788121, 932788121, 2951917554, 2951917554, 1419203735, 1419203735
.long   1817865306, 1817865306, 3434466485, 3434466485, 4233100367, 4233100367, 300552682, 300552682
.long   975321634, 975321634, 2781586891, 2781586891, 3889883098, 3889883098, 3935038091, 3935038091
.long   2197127925, 2197127925, 2130083574, 2130083574, 3598308985, 3598308985, 2308082066, 2308082066
.long   2382925320, 2382925320, 1228228917, 1228228917, 1884909657, 1884909657, 3466710689, 3466710689
.long   1211451445, 1211451445, 2977739132, 2977739132, 3144137575, 3144137575, 3080959907, 3080959907
.long   945698910, 945698910, 3015160759, 3015160759, 345707675, 345707675, 826945866, 826945866
.long   2043640271, 2043640271, 2964828343, 2964828343, 2628099237, 2628099237, 4154390430, 4154390430
.long   483794134, 483794134, 3288646660, 3288646660, 2696454328, 2696454328, 2122350208, 2122350208
.long   1371427262, 1371427262, 411506823, 411506823, 3577664830, 3577664830, 976632374, 976632374
.long   2708054377, 2708054377, 723790628, 723790628, 3181559202, 3181559202, 3346712442, 3346712442
.long   3617642400, 3617642400, 1408848889, 1408848889, 519905021, 519905021, 1323716326, 1323716326
.long   1474648037, 1474648037, 2773853525, 2773853525, 3580220773, 3580220773, 1143096354, 1143096354
.long   2221638763, 2221638763, 1563647283, 1563647283, 2417791004, 2417791004, 1327583009, 1327583009
.long   2722275906, 2722275906, 3786662323, 3786662323, 1141785614, 1141785614, 2779030948, 2779030948
.align  32
.Lmlkem_invzetas_2:
.long   77005975, 77005975, 160172428, 160172428, 25821578, 25821578, 79889603, 79889603
.long   150735100, 150735100, 95356335, 95356335, 138741829, 138741829, 105317959, 105317959
.long   160106891, 160106891, 36307498, 36307498, 77268123, 77268123, 143263882, 143263882
.long   150931711, 150931711, 191761262, 191761262, 146606269, 146606269, 34406925, 34406925
.long   48169695, 48169695, 56558431, 56558431, 181406416, 181406416, 80610510, 80610510
.long   168561164, 168561164, 36438572, 36438572, 197266370, 197266370, 148506842, 148506842
.long   110364308, 110364308, 81200343, 81200343, 51118860, 51118860, 193596298, 193596298
.long   7143533, 7143533, 84673804, 84673804, 67568647, 67568647, 114362065, 114362065
.long   176163456, 176163456, 200608757, 200608757, 65012704, 65012704, 170134052, 170134052
.long   61670317, 61670317, 58459004, 58459004, 66913277, 66913277, 156633430, 156633430
.long   42074754, 42074754, 122423116, 122423116, 155781449, 155781449, 97125834, 97125834
.long   100926980, 100926980, 35389980, 35389980, 109971086, 109971086, 106563162, 106563162
.long   18284823, 18284823, 20578618, 20578618, 76874901, 76874901, 168626701, 168626701
.long   202902552, 202902552, 3145776, 3145776, 43713179, 43713179, 125831040, 125831040
.long   146081973, 146081973, 68224017, 68224017, 170789422, 170789422, 110888604, 110888604
.long   44565160, 44565160, 179964602, 179964602, 37225016, 37225016, 217058544, 217058544
.long   1515936347, 1515936347, 3153181681, 3153181681, 508304972, 508304972, 1572691389, 1572691389
.long   2967384286, 2967384286, 1877176291, 1877176291, 2731320012, 2731320012, 2073328532, 2073328532
.long   3151870941, 3151870941, 714746522, 714746522, 1521113770, 1521113770, 2820319258, 2820319258
.long   2971250969, 2971250969, 3775062274, 3775062274, 2886118406, 2886118406, 677324895, 677324895
.long   948254853, 948254853, 1113408093, 1113408093, 3571176667, 3571176667, 1586912918, 1586912918
.long   3318334921, 3318334921, 717302465, 717302465, 3883460472, 3883460472, 2923540033, 2923540033
.long   2172617087, 2172617087, 1598512967, 1598512967, 1006320635, 1006320635, 3811173161, 3811173161
.long   140576865, 140576865, 1666868058, 1666868058, 1330138952, 1330138952, 2251327024, 2251327024
.long   3468021429, 3468021429, 3949259620, 3949259620, 1279806536, 1279806536, 3349268385, 3349268385
.long   1214007388, 1214007388, 1150829720, 1150829720, 1317228163, 1317228163, 3083515850, 3083515850
.long   828256606, 828256606, 2410057638, 2410057638, 3066738378, 3066738378, 1912041975, 1912041975
.long   1986885229, 1986885229, 696658310, 696658310, 2164883721, 2164883721, 2097839370, 2097839370
.long   359929204, 359929204, 405084197, 405084197, 1513380404, 1513380404, 3319645661, 3319645661
.long   3994414613, 3994414613, 61866928, 61866928, 860500810, 860500810, 2477101989, 2477101989
.long   2875763560, 2875763560, 1343049741, 1343049741, 3362179174, 3362179174, 2182971933, 2182971933
.long   877278282, 877278282, 3542799146, 3542799146, 732769197, 732769197, 4273077937, 4273077937
.align  32
.Lmlkem_invzetas_4:
.long   158534003, 158534003, 158534003, 158534003, 137758774, 137758774, 137758774, 137758774
.long   14352603, 14352603, 14352603, 14352603, 56034135, 56034135, 56034135, 56034135
.long   175704697, 175704697, 175704697, 175704697, 121112376, 121112376, 121112376, 121112376
.long   46662344, 46662344, 46662344, 46662344, 44696234, 44696234, 44696234, 44696234
.long   60752799, 60752799, 60752799, 60752799, 117638915, 117638915, 117638915, 117638915
.long   30212557, 30212557, 30212557, 30212557, 123930467, 123930467, 123930467, 123930467
.long   188549949, 188549949, 188549949, 188549949, 165284314, 165284314, 165284314, 165284314
.long   124127078, 124127078, 124127078, 124127078, 66192370, 66192370, 66192370, 66192370
.long   92669318, 92669318, 92669318, 92669318, 131663833, 131663833, 131663833, 131663833
.long   216009952, 216009952, 216009952, 216009952, 30409168, 30409168, 30409168, 30409168
.long   176753289, 176753289, 176753289, 176753289, 53478192, 53478192, 53478192, 53478192
.long   88606024, 88606024, 88606024, 88606024, 175573623, 175573623, 175573623, 175573623
.long   83494138, 83494138, 83494138, 83494138, 68944924, 68944924, 68944924, 68944924
.long   67175425, 67175425, 67175425, 67175425, 139724884, 139724884, 139724884, 139724884
.long   103089701, 103089701, 103089701, 103089701, 4980812, 4980812, 4980812, 4980812
.long   196479926, 196479926, 196479926, 196479926, 199232480, 199232480, 199232480, 199232480
.long   3120937477, 3120937477, 3120937477, 3120937477, 2711921060, 2711921060, 2711921060, 2711921060
.long   282530007, 282530007, 282530007, 282530007, 1103053247, 1103053247, 1103053247, 1103053247
.long   3458977323, 3458977323, 3458977323, 3458977323, 2384236060, 2384236060, 2384236060, 2384236060
.long   918566592, 918566592, 918566592, 918566592, 879899762, 879899762, 879899762, 879899762
.long   1195984713, 1195984713, 1195984713, 1195984713, 2315880969, 2315880969, 2315880969, 2315880969
.long   594748275, 594748275, 594748275, 594748275, 2439680362, 2439680362, 2439680362, 2439680362
.long   3711819069, 3711819069, 3711819069, 3711819069, 3253846513, 3253846513, 3253846513, 3253846513
.long   2443612582, 2443612582, 2443612582, 2443612582, 1303072171, 1303072171, 1303072171, 1303072171
.long   1824287932, 1824287932, 1824287932, 1824287932, 2591922813, 2591922813, 2591922813, 2591922813
.long   4252433782, 4252433782, 4252433782, 4252433782, 598614958, 598614958, 598614958, 598614958
.long   3479621478, 3479621478, 3479621478, 3479621478, 1052786368, 1052786368, 1052786368, 1052786368
.long   1744332792, 1744332792, 1744332792, 1744332792, 3456355843, 3456355843, 3456355843, 3456355843
.long   1643667960, 1643667960, 1643667960, 1643667960, 1357271270, 1357271270, 1357271270, 1357271270
.long   1322405586, 1322405586, 1322405586, 1322405586, 2750653427, 2750653427, 2750653427, 2750653427
.long   2029418742, 2029418742, 2029418742, 2029418742, 98043352, 98043352, 98043352, 98043352
.long   3867928203, 3867928203, 3867928203, 3867928203, 3922127302, 3922127302, 3922127302, 3922127302
.align  32
.Lmlkem_invzetas_8:
.long   164366796, 164366796, 164366796, 164366796, 164366796, 164366796, 164366796, 164366796
.long   88802635, 88802635, 88802635, 88802635, 88802635, 88802635, 88802635, 88802635
.long   29491650, 29491650, 29491650, 29491650, 29491650, 29491650, 29491650, 29491650
.long   61342632, 61342632, 61342632, 61342632, 61342632, 61342632, 61342632, 61342632
.long   29295039, 29295039, 29295039, 29295039, 29295039, 29295039, 29295039, 29295039
.long   183110378, 183110378, 183110378, 183110378, 183110378, 183110378, 183110378, 183110378
.long   80938195, 80938195, 80938195, 80938195, 80938195, 80938195, 80938195, 80938195
.long   124716911, 124716911, 124716911, 124716911, 124716911, 124716911, 124716911, 124716911
.long   130811852, 130811852, 130811852, 130811852, 130811852, 130811852, 130811852, 130811852
.long   71369793, 71369793, 71369793, 71369793, 71369793, 71369793, 71369793, 71369793
.long   214502601, 214502601, 214502601, 214502601, 214502601, 214502601, 214502601, 214502601
.long   18546971, 18546971, 18546971, 18546971, 18546971, 18546971, 18546971, 18546971
.long   121440061, 121440061, 121440061, 121440061, 121440061, 121440061, 121440061, 121440061
.long   130418630, 130418630, 130418630, 130418630, 130418630, 130418630, 130418630, 130418630
.long   57803634, 57803634, 57803634, 57803634, 57803634, 57803634, 57803634, 57803634
.long   198773721, 198773721, 198773721, 198773721, 198773721, 198773721, 198773721, 198773721
.long   3235758301, 3235758301, 3235758301, 3235758301, 3235758301, 3235758301, 3235758301, 3235758301
.long   1748199475, 1748199475, 1748199475, 1748199475, 1748199475, 1748199475, 1748199475, 1748199475
.long   580526746, 580526746, 580526746, 580526746, 580526746, 580526746, 580526746, 580526746
.long   1207584762, 1207584762, 1207584762, 1207584762, 1207584762, 1207584762, 1207584762, 1207584762
.long   576660063, 576660063, 576660063, 576660063, 576660063, 576660063, 576660063, 576660063
.long   3604731611, 3604731611, 3604731611, 3604731611, 3604731611, 3604731611, 3604731611, 3604731611
.long   1593335544, 1593335544, 1593335544, 1593335544, 1593335544, 1593335544, 1593335544, 1593335544
.long   2455212631, 2455212631, 2455212631, 2455212631, 2455212631, 2455212631, 2455212631, 2455212631
.long   2575210878, 2575210878, 2575210878, 2575210878, 2575210878, 2575210878, 2575210878, 2575210878
.long   1404982206, 1404982206, 1404982206, 1404982206, 1404982206, 1404982206, 1404982206, 1404982206
.long   4222745521, 4222745521, 4222745521, 4222745521, 4222745521, 4222745521, 4222745521, 4222745521
.long   365106627, 365106627, 365106627, 365106627, 365106627, 365106627, 365106627, 365106627
.long   2390658686, 2390658686, 2390658686, 2390658686, 2390658686, 2390658686, 2390658686, 2390658686
.long   2567411975, 2567411975, 2567411975, 2567411975, 2567411975, 2567411975, 2567411975, 2567411975
.long   1137918931, 1137918931, 1137918931, 1137918931, 1137918931, 1137918931, 1137918931, 1137918931
.long   3913083196, 3913083196, 3913083196, 3913083196, 3913083196, 3913083196, 3913083196, 3913083196
.align  32
.Lmlkem_vec_q:
.long   218172673, 218172673, 218172673, 218172673, 218172673, 218172673, 218172673, 218172673
.align  32
.Lmlkem_vec_r:
.long   149752045, 149752045, 149752045, 149752045, 149752045, 149752045, 149752045, 149752045
.Lmlkem_vec_r_shoup:
.long   2948050871, 2948050871, 2948050871, 2948050871, 2948050871, 2948050871, 2948050871, 2948050871
.Lmlkem_vec_q32:
.long   3329, 3329, 3329, 3329, 3329, 3329, 3329, 3329
.Lmlkem_vec_qinv:
.long   3327, 3327, 3327, 3327, 3327, 3327, 3327, 3327
.Lmlkem_vec_mask16:
.long   65535, 65535, 65535, 65535, 65535, 65535, 65535, 65535
.Lmlkem_swap_pairs:
.byte   2, 3, 0, 1, 6, 7, 4, 5, 10, 11, 8, 9, 14, 15, 12, 13, 2, 3, 0, 1, 6, 7, 4, 5, 10, 11, 8, 9, 14, 15, 12, 13
.Lmlkem_interleave:
.byte   0, 1, 8, 9, 2, 3, 10, 11, 4, 5, 12, 13, 6, 7, 14, 15, 0, 1, 8, 9, 2, 3, 10, 11, 4, 5, 12, 13, 6, 7, 14, 15
.align  32
.Lmlkem_modroots:
.long   1114113, 217055233, 180944897, 37224449, 38207489, 179961857, 173604865, 44564481
.long   21889024, 4273012736, 3562143744, 732758016, 752156672, 3542745088, 3417636864, 877264896
.long   107282433, 110886913, 47382529, 170786817, 149946369, 68222977, 72089601, 146079745
.long   2111963136, 2182938624, 932773888, 3362127872, 2951872512, 1343029248, 1419182080, 2875719680
.long   92340225, 125829121, 174456833, 43712513, 215023617, 3145729, 15269889, 202899457
.long   1817837568, 2477064192, 3434414080, 860487680, 4233035776, 61865984, 300548096, 3994353664
.long   49545217, 168624129, 141295617, 76873729, 197591041, 20578305, 199884801, 18284545
.long   975306752, 3319595008, 2781544448, 1513357312, 3889823744, 405078016, 3934978048, 359923712
.long   111607809, 106561537, 108199937, 109969409, 182779905, 35389441, 117243905, 100925441
.long   2197094400, 2097807360, 2130051072, 2164850688, 3598254080, 696647680, 2308046848, 1986854912
.long   121044993, 97124353, 62390273, 155779073, 95748097, 122421249, 176095233, 42074113
.long   2382888960, 1912012800, 1228210176, 3066691584, 1884880896, 2410020864, 3466657792, 828243968
.long   61538305, 156631041, 151257089, 66912257, 159711233, 58458113, 156499969, 61669377
.long   1211432960, 3083468800, 2977693696, 1317208064, 3144089600, 1150812160, 3080912896, 1213988864
.long   48037889, 170131457, 153157633, 65011713, 17563649, 200605697, 42008577, 176160769
.long   945684480, 3349217280, 3015114752, 1279787008, 345702400, 3949199360, 826933248, 3467968512
.long   103809025, 114360321, 150601729, 67567617, 133496833, 84672513, 211025921, 7143425
.long   2043609088, 2251292672, 2964783104, 1330118656, 2628059136, 1666842624, 4154327040, 140574720
.long   24576001, 193593345, 167051265, 51118081, 136970241, 81199105, 107806721, 110362625
.long   483786752, 3811115008, 3288596480, 1006305280, 2696413184, 1598488576, 2122317824, 2172583936
.long   69664769, 148504577, 20905985, 197263361, 181731329, 36438017, 49610753, 168558593
.long   1371406336, 2923495424, 411500544, 3883401216, 3577610240, 717291520, 976617472, 3318284288
.long   137560065, 80609281, 36765697, 181403649, 161611777, 56557569, 170000385, 48168961
.long   2708013056, 1586888704, 723779584, 3571122176, 3181510656, 1113391104, 3346661376, 948240384
.long   183762945, 34406401, 71565313, 146604033, 26411009, 191758337, 67239937, 150929409
.long   3617587200, 677314560, 1408827392, 2886074368, 519897088, 3775004672, 1323696128, 2971205632
.long   74907649, 143261697, 140902401, 77266945, 181862401, 36306945, 58064897, 160104449
.long   1474625536, 2820276224, 2773811200, 1521090560, 3580166144, 714735616, 1143078912, 3151822848
.long   112852993, 105316353, 79429633, 138739713, 122814465, 95354881, 67436545, 150732801
.long   2221604864, 2073296896, 1563623424, 2731278336, 2417754112, 1877147648, 1327562752, 2967339008
.long   138280961, 79888385, 192348161, 25821185, 57999361, 160169985, 141164545, 77004801
.long   2722234368, 1572667392, 3786604544, 508297216, 1141768192, 3153133568, 2778988544, 1515913216
        .section ".note.gnu.property", "a"
        .p2align 3
        .long 1f - 0f
        .long 4f - 1f
        .long 5
0:
        # "GNU" encoded with .byte, since .asciz isn't supported
        # on Solaris.
        .byte 0x47
        .byte 0x4e
        .byte 0x55
        .byte 0
1:
        .p2align 3
        .long 0xc0000002
        .long 3f - 2f
2:
        .long 3
3:
        .p2align 3
4:
