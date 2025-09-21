	.text
	.file	"ref.c"
	.globl	evens
	.p2align	4, 0x90
	.type	evens,@function
evens:
	xorl	%r9d, %r9d
	testl	%edx, %edx
	cmovlel	%r9d, %edx
	jle	.LBB0_6
	cmpl	$1, %edx
	jne	.LBB0_7
	xorl	%ecx, %ecx
.LBB0_3:
	testb	$1, %dl
	je	.LBB0_6
	movl	(%rdi,%rcx,4), %ecx
	testb	$1, %cl
	jne	.LBB0_6
	movslq	%r9d, %rax
	movl	%ecx, (%rsi,%rax,4)
.LBB0_6:
	retq
.LBB0_7:
	movl	%edx, %r8d
	andl	$2147483646, %r8d
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
	jmp	.LBB0_8
	.p2align	4, 0x90
.LBB0_12:
	addq	$2, %rcx
	cmpq	%rcx, %r8
	je	.LBB0_3
.LBB0_8:
	movl	(%rdi,%rcx,4), %eax
	testb	$1, %al
	je	.LBB0_9
	movl	4(%rdi,%rcx,4), %eax
	testb	$1, %al
	jne	.LBB0_12
	jmp	.LBB0_11
	.p2align	4, 0x90
.LBB0_9:
	movslq	%r9d, %r9
	movl	%eax, (%rsi,%r9,4)
	addl	$1, %r9d
	movl	4(%rdi,%rcx,4), %eax
	testb	$1, %al
	jne	.LBB0_12
.LBB0_11:
	movslq	%r9d, %r9
	movl	%eax, (%rsi,%r9,4)
	addl	$1, %r9d
	jmp	.LBB0_12
.Lfunc_end0:
	.size	evens, .Lfunc_end0-evens

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
