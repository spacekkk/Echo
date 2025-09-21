	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	1
	.long	1
	.long	1
	.long	1
.LCPI0_1:
	.long	1
	.long	2
	.long	3
	.long	4
.LCPI0_2:
	.long	4
	.long	4
	.long	4
	.long	4
.LCPI0_3:
	.long	8
	.long	8
	.long	8
	.long	8
.LCPI0_4:
	.long	12
	.long	12
	.long	12
	.long	12
.LCPI0_5:
	.long	16
	.long	16
	.long	16
	.long	16
	.text
	.globl	prod_n_squared
	.p2align	4, 0x90
	.type	prod_n_squared,@function
prod_n_squared:
	movl	$1, %eax
	cmpl	$2, %edi
	jl	.LBB0_11
	leal	-1(%rdi), %edx
	movl	$1, %ecx
	movl	$1, %eax
	cmpl	$8, %edx
	jb	.LBB0_10
	movl	%edx, %ecx
	andl	$-8, %ecx
	leal	-8(%rcx), %esi
	movl	%esi, %eax
	shrl	$3, %eax
	addl	$1, %eax
	testl	%esi, %esi
	je	.LBB0_3
	movl	%eax, %esi
	andl	$-2, %esi
	movdqa	.LCPI0_0(%rip), %xmm0
	movdqa	.LCPI0_1(%rip), %xmm4
	movdqa	.LCPI0_2(%rip), %xmm8
	movdqa	.LCPI0_3(%rip), %xmm9
	movdqa	.LCPI0_4(%rip), %xmm10
	movdqa	.LCPI0_5(%rip), %xmm11
	movdqa	%xmm0, %xmm1
	.p2align	4, 0x90
.LBB0_5:
	movdqa	%xmm4, %xmm2
	paddd	%xmm8, %xmm2
	pshufd	$245, %xmm0, %xmm3
	pshufd	$245, %xmm4, %xmm5
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm4, %xmm0
	pshufd	$245, %xmm1, %xmm7
	pshufd	$245, %xmm2, %xmm6
	pmuludq	%xmm6, %xmm7
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm4, %xmm0
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm6, %xmm7
	movdqa	%xmm4, %xmm2
	paddd	%xmm9, %xmm2
	movdqa	%xmm4, %xmm5
	paddd	%xmm10, %xmm5
	pshufd	$245, %xmm2, %xmm6
	pmuludq	%xmm6, %xmm3
	pmuludq	%xmm2, %xmm0
	pshufd	$245, %xmm5, %xmm12
	pmuludq	%xmm12, %xmm7
	pmuludq	%xmm5, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm6, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm5, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm12, %xmm7
	pshufd	$232, %xmm7, %xmm2
	punpckldq	%xmm2, %xmm1
	paddd	%xmm11, %xmm4
	addl	$-2, %esi
	jne	.LBB0_5
	testb	$1, %al
	je	.LBB0_8
.LBB0_7:
	movdqa	.LCPI0_2(%rip), %xmm2
	paddd	%xmm4, %xmm2
	pshufd	$245, %xmm0, %xmm3
	pshufd	$245, %xmm4, %xmm5
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm4, %xmm0
	pshufd	$245, %xmm1, %xmm6
	pshufd	$245, %xmm2, %xmm7
	pmuludq	%xmm7, %xmm6
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm0
	pmuludq	%xmm2, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm7, %xmm6
	pshufd	$232, %xmm6, %xmm2
	punpckldq	%xmm2, %xmm1
.LBB0_8:
	pshufd	$245, %xmm0, %xmm2
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$170, %xmm3, %xmm1
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%ecx, %edx
	je	.LBB0_11
	orl	$1, %ecx
	.p2align	4, 0x90
.LBB0_10:
	imull	%ecx, %eax
	imull	%ecx, %eax
	addl	$1, %ecx
	cmpl	%ecx, %edi
	jne	.LBB0_10
.LBB0_11:
	retq
.LBB0_3:
	movdqa	.LCPI0_0(%rip), %xmm0
	movdqa	.LCPI0_1(%rip), %xmm4
	movdqa	%xmm0, %xmm1
	testb	$1, %al
	jne	.LBB0_7
	jmp	.LBB0_8
.Lfunc_end0:
	.size	prod_n_squared, .Lfunc_end0-prod_n_squared

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
