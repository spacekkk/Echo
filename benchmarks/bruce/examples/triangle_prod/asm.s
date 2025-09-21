	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.zero	4
	.long	1
	.long	1
	.long	1
.LCPI0_1:
	.long	1
	.long	1
	.long	1
	.long	1
.LCPI0_2:
	.long	1
	.long	2
	.long	3
	.long	4
.LCPI0_3:
	.long	4
	.long	4
	.long	4
	.long	4
.LCPI0_4:
	.long	8
	.long	8
	.long	8
	.long	8
.LCPI0_5:
	.long	12
	.long	12
	.long	12
	.long	12
.LCPI0_6:
	.long	16
	.long	16
	.long	16
	.long	16
.LCPI0_7:
	.long	20
	.long	20
	.long	20
	.long	20
.LCPI0_8:
	.long	24
	.long	24
	.long	24
	.long	24
.LCPI0_9:
	.long	28
	.long	28
	.long	28
	.long	28
.LCPI0_10:
	.long	32
	.long	32
	.long	32
	.long	32
	.text
	.globl	triangle_prod
	.p2align	4, 0x90
	.type	triangle_prod,@function
triangle_prod:
	movl	$1, %eax
	cmpl	$2, %edi
	jl	.LBB0_14
	movl	$1, %ecx
	xorl	%edx, %edx
	movl	$-8, %r10d
	movdqa	.LCPI0_4(%rip), %xmm13
	movdqa	.LCPI0_5(%rip), %xmm4
	movdqa	.LCPI0_6(%rip), %xmm9
	movdqa	.LCPI0_7(%rip), %xmm14
	movdqa	.LCPI0_8(%rip), %xmm15
	movdqa	.LCPI0_9(%rip), %xmm3
	movdqa	.LCPI0_10(%rip), %xmm11
	movl	$1, %eax
	jmp	.LBB0_2
.LBB0_12:
	movdqa	.LCPI0_9(%rip), %xmm3
	.p2align	4, 0x90
.LBB0_13:
	addl	$1, %ecx
	addl	$1, %edx
	addl	$1, %r10d
	cmpl	%edi, %ecx
	je	.LBB0_14
.LBB0_2:
	cmpl	$1, %ecx
	je	.LBB0_13
	movl	$1, %esi
	cmpl	$8, %edx
	jb	.LBB0_16
	movl	%r10d, %r8d
	shrl	$3, %r8d
	leal	-8(%rdx), %esi
	movl	%esi, %r9d
	shrl	$3, %r9d
	addl	$1, %r9d
	movd	%eax, %xmm2
	movaps	.LCPI0_0(%rip), %xmm1
	movss	%xmm2, %xmm1
	cmpl	$24, %esi
	jae	.LBB0_6
	movdqa	.LCPI0_2(%rip), %xmm10
	movdqa	.LCPI0_1(%rip), %xmm2
	jmp	.LBB0_8
.LBB0_6:
	leal	1(%r8), %eax
	andl	$-4, %eax
	movdqa	.LCPI0_2(%rip), %xmm10
	movdqa	.LCPI0_1(%rip), %xmm2
	movdqa	%xmm3, %xmm12
	.p2align	4, 0x90
.LBB0_7:
	movdqa	%xmm10, %xmm6
	paddd	.LCPI0_3(%rip), %xmm6
	pshufd	$245, %xmm1, %xmm7
	pshufd	$245, %xmm10, %xmm8
	pmuludq	%xmm7, %xmm8
	pmuludq	%xmm10, %xmm1
	pshufd	$245, %xmm2, %xmm7
	movdqa	%xmm9, %xmm0
	pshufd	$245, %xmm6, %xmm9
	pmuludq	%xmm7, %xmm9
	pmuludq	%xmm2, %xmm6
	movdqa	%xmm10, %xmm2
	paddd	%xmm13, %xmm2
	movdqa	%xmm10, %xmm7
	paddd	%xmm4, %xmm7
	pmuludq	%xmm2, %xmm1
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm8, %xmm2
	pmuludq	%xmm7, %xmm6
	pshufd	$245, %xmm7, %xmm7
	pmuludq	%xmm9, %xmm7
	movdqa	%xmm0, %xmm9
	movdqa	%xmm10, %xmm5
	paddd	%xmm0, %xmm5
	movdqa	%xmm10, %xmm0
	paddd	%xmm14, %xmm0
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm1, %xmm5
	movdqa	%xmm4, %xmm8
	pshufd	$245, %xmm0, %xmm4
	pmuludq	%xmm7, %xmm4
	pmuludq	%xmm6, %xmm0
	movdqa	%xmm10, %xmm2
	paddd	%xmm15, %xmm2
	movdqa	%xmm10, %xmm6
	paddd	%xmm12, %xmm6
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm1
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pmuludq	%xmm6, %xmm0
	pshufd	$232, %xmm0, %xmm2
	pshufd	$245, %xmm6, %xmm0
	pmuludq	%xmm4, %xmm0
	movdqa	%xmm8, %xmm4
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm11, %xmm10
	addl	$-4, %eax
	jne	.LBB0_7
.LBB0_8:
	movl	%edx, %esi
	andl	$-8, %esi
	movdqa	%xmm1, %xmm6
	movdqa	%xmm2, %xmm7
	testb	$3, %r9b
	movdqa	.LCPI0_3(%rip), %xmm5
	je	.LBB0_11
	addb	$1, %r8b
	movzbl	%r8b, %eax
	andl	$3, %eax
	.p2align	4, 0x90
.LBB0_10:
	movdqa	%xmm10, %xmm0
	paddd	%xmm5, %xmm0
	movdqa	%xmm10, %xmm3
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm6
	pshufd	$245, %xmm1, %xmm1
	pshufd	$245, %xmm10, %xmm3
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm1
	punpckldq	%xmm1, %xmm6
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm7
	pshufd	$245, %xmm2, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm7
	paddd	%xmm13, %xmm10
	movdqa	%xmm6, %xmm1
	movdqa	%xmm7, %xmm2
	addl	$-1, %eax
	jne	.LBB0_10
.LBB0_11:
	pshufd	$245, %xmm6, %xmm0
	pshufd	$245, %xmm7, %xmm1
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm6, %xmm7
	pshufd	$238, %xmm7, %xmm0
	pmuludq	%xmm7, %xmm0
	pshufd	$170, %xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm0, %xmm2
	movd	%xmm2, %eax
	cmpl	%esi, %edx
	je	.LBB0_12
	orl	$1, %esi
	movdqa	.LCPI0_9(%rip), %xmm3
	.p2align	4, 0x90
.LBB0_16:
	imull	%esi, %eax
	addl	$1, %esi
	cmpl	%esi, %ecx
	jne	.LBB0_16
	jmp	.LBB0_13
.LBB0_14:
	retq
.Lfunc_end0:
	.size	triangle_prod, .Lfunc_end0-triangle_prod

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
