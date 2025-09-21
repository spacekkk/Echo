	.text
	.file	"ref.c"
	.globl	muleq
	.p2align	4, 0x90
	.type	muleq,@function
muleq:
	xorl	%r9d, %r9d
	testl	%edx, %edx
	cmovgl	%edx, %r9d
	jle	.LBB0_16
	cmpl	$8, %r9d
	jb	.LBB0_2
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	.LBB0_6
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	.LBB0_6
.LBB0_2:
	xorl	%ecx, %ecx
.LBB0_12:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	.LBB0_14
	.p2align	4, 0x90
.LBB0_13:
	movl	(%rdi,%rcx,4), %eax
	imull	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	.LBB0_13
.LBB0_14:
	cmpq	$3, %r8
	jb	.LBB0_16
	.p2align	4, 0x90
.LBB0_15:
	movl	(%rdi,%rcx,4), %eax
	imull	(%rsi,%rcx,4), %eax
	movl	4(%rdi,%rcx,4), %edx
	movl	%eax, (%rdi,%rcx,4)
	imull	4(%rsi,%rcx,4), %edx
	movl	%edx, 4(%rdi,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	imull	8(%rsi,%rcx,4), %eax
	movl	%eax, 8(%rdi,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	imull	12(%rsi,%rcx,4), %eax
	movl	%eax, 12(%rdi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r9
	jne	.LBB0_15
	jmp	.LBB0_16
.LBB0_6:
	movl	%r9d, %ecx
	andl	$2147483640, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	.LBB0_17
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_8:
	movdqu	(%rsi,%rdx,4), %xmm1
	movdqu	16(%rsi,%rdx,4), %xmm2
	movdqu	(%rdi,%rdx,4), %xmm3
	movdqu	16(%rdi,%rdx,4), %xmm4
	movdqu	32(%rdi,%rdx,4), %xmm5
	movdqu	48(%rdi,%rdx,4), %xmm0
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm3
	pshufd	$245, %xmm4, %xmm1
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm4
	movdqu	%xmm3, (%rdi,%rdx,4)
	movdqu	%xmm4, 16(%rdi,%rdx,4)
	movdqu	32(%rsi,%rdx,4), %xmm1
	movdqu	48(%rsi,%rdx,4), %xmm2
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm1, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm4, 32(%rdi,%rdx,4)
	movdqu	%xmm0, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	.LBB0_8
	testb	$1, %r8b
	je	.LBB0_11
.LBB0_10:
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm3, 16(%rdi,%rdx,4)
.LBB0_11:
	cmpq	%r9, %rcx
	jne	.LBB0_12
.LBB0_16:
	retq
.LBB0_17:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	.LBB0_10
	jmp	.LBB0_11
.Lfunc_end0:
	.size	muleq, .Lfunc_end0-muleq

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
