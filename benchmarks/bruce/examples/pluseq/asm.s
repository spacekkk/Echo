	.text
	.file	"ref.c"
	.globl	pluseq
	.p2align	4, 0x90
	.type	pluseq,@function
pluseq:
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
	movl	(%rsi,%rcx,4), %eax
	addl	%eax, (%rdi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	.LBB0_13
.LBB0_14:
	cmpq	$3, %r8
	jb	.LBB0_16
	.p2align	4, 0x90
.LBB0_15:
	movl	(%rsi,%rcx,4), %eax
	addl	%eax, (%rdi,%rcx,4)
	movl	4(%rsi,%rcx,4), %eax
	addl	%eax, 4(%rdi,%rcx,4)
	movl	8(%rsi,%rcx,4), %eax
	addl	%eax, 8(%rdi,%rcx,4)
	movl	12(%rsi,%rcx,4), %eax
	addl	%eax, 12(%rdi,%rcx,4)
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
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	32(%rdi,%rdx,4), %xmm1
	movdqu	48(%rdi,%rdx,4), %xmm3
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
	movdqu	32(%rsi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	48(%rsi,%rdx,4), %xmm1
	paddd	%xmm3, %xmm1
	movdqu	%xmm0, 32(%rdi,%rdx,4)
	movdqu	%xmm1, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	.LBB0_8
	testb	$1, %r8b
	je	.LBB0_11
.LBB0_10:
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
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
	.size	pluseq, .Lfunc_end0-pluseq

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
