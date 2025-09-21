	.text
	.file	"ref.c"
	.globl	sum_abs
	.p2align	4, 0x90
	.type	sum_abs,@function
sum_abs:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovlel	%eax, %esi
	jle	.LBB0_11
	cmpl	$8, %esi
	jae	.LBB0_3
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	jmp	.LBB0_10
.LBB0_3:
	movl	%esi, %r9d
	andl	$2147483640, %r9d
	leaq	-8(%r9), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	.LBB0_4
	movq	%r8, %rax
	andq	$-2, %rax
	pxor	%xmm4, %xmm4
	xorl	%edx, %edx
	pxor	%xmm3, %xmm3
	.p2align	4, 0x90
.LBB0_6:
	movdqu	(%rdi,%rdx,4), %xmm5
	movdqu	16(%rdi,%rdx,4), %xmm2
	movdqu	32(%rdi,%rdx,4), %xmm0
	movdqu	48(%rdi,%rdx,4), %xmm1
	movdqa	%xmm5, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm5
	pxor	%xmm6, %xmm5
	paddd	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm2
	pxor	%xmm4, %xmm2
	paddd	%xmm3, %xmm2
	movdqa	%xmm0, %xmm3
	psrad	$31, %xmm3
	paddd	%xmm3, %xmm0
	pxor	%xmm3, %xmm0
	paddd	%xmm5, %xmm0
	movdqa	%xmm1, %xmm3
	psrad	$31, %xmm3
	paddd	%xmm3, %xmm1
	pxor	%xmm3, %xmm1
	paddd	%xmm2, %xmm1
	addq	$16, %rdx
	movdqa	%xmm0, %xmm4
	movdqa	%xmm1, %xmm3
	addq	$-2, %rax
	jne	.LBB0_6
	testb	$1, %r8b
	je	.LBB0_9
.LBB0_8:
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
	movdqa	%xmm2, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm2
	pxor	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	movdqa	%xmm3, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm3
	pxor	%xmm2, %xmm3
	paddd	%xmm3, %xmm1
.LBB0_9:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%rsi, %r9
	je	.LBB0_11
	.p2align	4, 0x90
.LBB0_10:
	movl	(%rdi,%r9,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	addl	%edx, %eax
	addq	$1, %r9
	cmpq	%r9, %rsi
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
	.size	sum_abs, .Lfunc_end0-sum_abs

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
