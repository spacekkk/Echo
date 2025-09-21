	.text
	.file	"ref.c"
	.globl	multiply_evens
	.p2align	4, 0x90
	.type	multiply_evens,@function
multiply_evens:
	xorl	%r8d, %r8d
	testl	%edx, %edx
	cmovgl	%edx, %r8d
	jle	.LBB0_6
	cmpl	$1, %r8d
	jne	.LBB0_7
	xorl	%edx, %edx
.LBB0_3:
	testb	$1, %r8b
	je	.LBB0_6
	movl	(%rdi,%rdx,4), %eax
	subl	(%rsi,%rdx,4), %eax
	testb	$1, %al
	jne	.LBB0_6
	imull	(%rsi), %eax
	movl	%eax, (%rcx)
.LBB0_6:
	retq
.LBB0_7:
	movl	%r8d, %r9d
	andl	$2147483646, %r9d
	xorl	%edx, %edx
	jmp	.LBB0_8
	.p2align	4, 0x90
.LBB0_12:
	addq	$2, %rdx
	cmpq	%rdx, %r9
	je	.LBB0_3
.LBB0_8:
	movl	(%rdi,%rdx,4), %eax
	subl	(%rsi,%rdx,4), %eax
	testb	$1, %al
	je	.LBB0_9
	movl	4(%rdi,%rdx,4), %eax
	subl	4(%rsi,%rdx,4), %eax
	testb	$1, %al
	jne	.LBB0_12
	jmp	.LBB0_11
	.p2align	4, 0x90
.LBB0_9:
	imull	(%rsi), %eax
	movl	%eax, (%rcx)
	movl	4(%rdi,%rdx,4), %eax
	subl	4(%rsi,%rdx,4), %eax
	testb	$1, %al
	jne	.LBB0_12
.LBB0_11:
	imull	(%rsi), %eax
	movl	%eax, (%rcx)
	jmp	.LBB0_12
.Lfunc_end0:
	.size	multiply_evens, .Lfunc_end0-multiply_evens

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
