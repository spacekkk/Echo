	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	1
	.long	1
	.long	1
	.long	1
	.text
	.globl	prod_sq_elts
	.p2align	4, 0x90
	.type	prod_sq_elts,@function
prod_sq_elts:
	xorl	%ecx, %ecx
	testl	%esi, %esi
	cmovgl	%esi, %ecx
	jle	.LBB0_1
	cmpl	$8, %ecx
	jae	.LBB0_4
	movl	$1, %eax
	xorl	%edx, %edx
	jmp	.LBB0_11
.LBB0_1:
	movl	$1, %eax
	retq
.LBB0_4:
	movl	%ecx, %edx
	andl	$2147483640, %edx
	leaq	-8(%rdx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	.LBB0_5
	movq	%r8, %rax
	andq	$-2, %rax
	movdqa	.LCPI0_0(%rip), %xmm0
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	.p2align	4, 0x90
.LBB0_7:
	movdqu	(%rdi,%rsi,4), %xmm6
	movdqu	16(%rdi,%rsi,4), %xmm7
	movdqu	32(%rdi,%rsi,4), %xmm9
	movdqu	48(%rdi,%rsi,4), %xmm8
	pshufd	$245, %xmm6, %xmm2
	pshufd	$245, %xmm0, %xmm4
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm6, %xmm0
	pshufd	$245, %xmm7, %xmm5
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm7, %xmm1
	pmuludq	%xmm6, %xmm0
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm7, %xmm1
	pmuludq	%xmm5, %xmm3
	pshufd	$245, %xmm9, %xmm2
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm9, %xmm0
	pshufd	$245, %xmm8, %xmm5
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm8, %xmm1
	pmuludq	%xmm9, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm8, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	addq	$16, %rsi
	addq	$-2, %rax
	jne	.LBB0_7
	testb	$1, %r8b
	je	.LBB0_10
.LBB0_9:
	movdqu	(%rdi,%rsi,4), %xmm2
	movdqu	16(%rdi,%rsi,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pshufd	$245, %xmm0, %xmm5
	pmuludq	%xmm4, %xmm5
	pmuludq	%xmm2, %xmm0
	pshufd	$245, %xmm3, %xmm6
	pshufd	$245, %xmm1, %xmm7
	pmuludq	%xmm6, %xmm7
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm5
	pshufd	$232, %xmm5, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm7
	pshufd	$232, %xmm7, %xmm2
	punpckldq	%xmm2, %xmm1
.LBB0_10:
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
	cmpq	%rcx, %rdx
	je	.LBB0_12
	.p2align	4, 0x90
.LBB0_11:
	movl	(%rdi,%rdx,4), %esi
	imull	%esi, %eax
	imull	%esi, %eax
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_11
.LBB0_12:
	retq
.LBB0_5:
	movdqa	.LCPI0_0(%rip), %xmm0
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	testb	$1, %r8b
	jne	.LBB0_9
	jmp	.LBB0_10
.Lfunc_end0:
	.size	prod_sq_elts, .Lfunc_end0-prod_sq_elts

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
