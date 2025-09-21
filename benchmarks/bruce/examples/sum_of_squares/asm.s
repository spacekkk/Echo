	.text
	.file	"ref.c"
	.globl	sum_of_squares
	.p2align	4, 0x90
	.type	sum_of_squares,@function
sum_of_squares:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovlel	%eax, %esi
	jle	.LBB0_11
	cmpl	$8, %esi
	jae	.LBB0_3
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_3:
	movl	%esi, %ecx
	andl	$2147483640, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	.LBB0_4
	movq	%r8, %rax
	andq	$-2, %rax
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
	.p2align	4, 0x90
.LBB0_6:
	movdqu	(%rdi,%rdx,4), %xmm3
	movdqu	16(%rdi,%rdx,4), %xmm4
	movdqu	32(%rdi,%rdx,4), %xmm5
	movdqu	48(%rdi,%rdx,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm6, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	paddd	%xmm0, %xmm3
	pshufd	$245, %xmm4, %xmm0
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	paddd	%xmm1, %xmm4
	pshufd	$245, %xmm5, %xmm1
	pmuludq	%xmm5, %xmm5
	pshufd	$232, %xmm5, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm3, %xmm0
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm1
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	paddd	%xmm4, %xmm1
	addq	$16, %rdx
	addq	$-2, %rax
	jne	.LBB0_6
	testb	$1, %r8b
	je	.LBB0_9
.LBB0_8:
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm3
	paddd	%xmm3, %xmm1
.LBB0_9:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%rsi, %rcx
	je	.LBB0_11
	.p2align	4, 0x90
.LBB0_10:
	movl	(%rdi,%rcx,4), %edx
	imull	%edx, %edx
	addl	%edx, %eax
	addq	$1, %rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_10
.LBB0_11:
	retq
.LBB0_4:
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
	testb	$1, %r8b
	jne	.LBB0_8
	jmp	.LBB0_9
.Lfunc_end0:
	.size	sum_of_squares, .Lfunc_end0-sum_of_squares

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
