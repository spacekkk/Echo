	.text
	.file	"ref.c"
	.globl	array_inc
	.p2align	4, 0x90
	.type	array_inc,@function
array_inc:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovgl	%esi, %eax
	jle	.LBB0_11
	cmpl	$8, %eax
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_3:
	movl	%eax, %ecx
	andl	$2147483640, %ecx
	leaq	-8(%rcx), %rdx
	movq	%rdx, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rdx, %rdx
	je	.LBB0_4
	movq	%r8, %rsi
	andq	$-2, %rsi
	xorl	%edx, %edx
	pcmpeqd	%xmm0, %xmm0
	.p2align	4, 0x90
.LBB0_6:
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	movdqu	32(%rdi,%rdx,4), %xmm3
	movdqu	48(%rdi,%rdx,4), %xmm4
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm4
	movdqu	%xmm3, 32(%rdi,%rdx,4)
	movdqu	%xmm4, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rsi
	jne	.LBB0_6
	testb	$1, %r8b
	je	.LBB0_9
.LBB0_8:
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	pcmpeqd	%xmm2, %xmm2
	psubd	%xmm2, %xmm0
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdi,%rdx,4)
	movdqu	%xmm1, 16(%rdi,%rdx,4)
.LBB0_9:
	cmpq	%rax, %rcx
	je	.LBB0_11
	.p2align	4, 0x90
.LBB0_10:
	addl	$1, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_10
.LBB0_11:
	retq
.LBB0_4:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	.LBB0_8
	jmp	.LBB0_9
.Lfunc_end0:
	.size	array_inc, .Lfunc_end0-array_inc

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
