	.text
	.file	"ref.c"
	.globl	array_sum
	.p2align	4, 0x90
	.type	array_sum,@function
array_sum:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovlel	%eax, %esi
	jle	.LBB0_12
	cmpl	$8, %esi
	jae	.LBB0_3
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	jmp	.LBB0_11
.LBB0_3:
	movl	%esi, %ecx
	andl	$2147483640, %ecx
	leaq	-8(%rcx), %rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %r8d
	andl	$3, %r8d
	cmpq	$24, %rdx
	jae	.LBB0_5
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
	jmp	.LBB0_7
.LBB0_5:
	andq	$-4, %rax
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
	.p2align	4, 0x90
.LBB0_6:
	movdqu	(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	32(%rdi,%rdx,4), %xmm1
	movdqu	48(%rdi,%rdx,4), %xmm3
	movdqu	64(%rdi,%rdx,4), %xmm4
	paddd	%xmm1, %xmm4
	paddd	%xmm2, %xmm4
	movdqu	80(%rdi,%rdx,4), %xmm2
	paddd	%xmm3, %xmm2
	paddd	%xmm0, %xmm2
	movdqu	96(%rdi,%rdx,4), %xmm0
	paddd	%xmm4, %xmm0
	movdqu	112(%rdi,%rdx,4), %xmm1
	paddd	%xmm2, %xmm1
	addq	$32, %rdx
	addq	$-4, %rax
	jne	.LBB0_6
.LBB0_7:
	testq	%r8, %r8
	je	.LBB0_10
	leaq	(%rdi,%rdx,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_9:
	movdqu	-16(%rax,%rdx), %xmm2
	paddd	%xmm2, %xmm0
	movdqu	(%rax,%rdx), %xmm2
	paddd	%xmm2, %xmm1
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	.LBB0_9
.LBB0_10:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%rsi, %rcx
	je	.LBB0_12
	.p2align	4, 0x90
.LBB0_11:
	addl	(%rdi,%rcx,4), %eax
	addq	$1, %rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_11
.LBB0_12:
	retq
.Lfunc_end0:
	.size	array_sum, .Lfunc_end0-array_sum

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
