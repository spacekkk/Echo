	.text
	.file	"ref.c"
	.globl	mem_cmp
	.p2align	4, 0x90
	.type	mem_cmp,@function
mem_cmp:
	xorl	%eax, %eax
	testl	%edx, %edx
	cmovlel	%eax, %edx
	jle	.LBB0_8
	cmpl	$1, %edx
	jne	.LBB0_9
	xorl	%r9d, %r9d
	xorl	%eax, %eax
.LBB0_3:
	testb	$1, %dl
	je	.LBB0_6
	testl	%r9d, %r9d
	jne	.LBB0_6
	movsbl	(%rdi,%rax), %r9d
	movsbl	(%rsi,%rax), %eax
	subl	%eax, %r9d
.LBB0_6:
	xorl	%edx, %edx
	movl	$1, %eax
	testl	%r9d, %r9d
	setne	%cl
	jle	.LBB0_7
.LBB0_8:
	retq
.LBB0_9:
	movl	%edx, %r8d
	andl	$2147483646, %r8d
	xorl	%r9d, %r9d
	xorl	%eax, %eax
	jmp	.LBB0_10
	.p2align	4, 0x90
.LBB0_14:
	addq	$2, %rax
	cmpq	%rax, %r8
	je	.LBB0_3
.LBB0_10:
	testl	%r9d, %r9d
	je	.LBB0_11
	testl	%r9d, %r9d
	jne	.LBB0_14
	jmp	.LBB0_13
	.p2align	4, 0x90
.LBB0_11:
	movsbl	(%rdi,%rax), %r9d
	movsbl	(%rsi,%rax), %ecx
	subl	%ecx, %r9d
	testl	%r9d, %r9d
	jne	.LBB0_14
.LBB0_13:
	movsbl	1(%rdi,%rax), %r9d
	movsbl	1(%rsi,%rax), %ecx
	subl	%ecx, %r9d
	jmp	.LBB0_14
.LBB0_7:
	movb	%cl, %dl
	negl	%edx
	movl	%edx, %eax
	retq
.Lfunc_end0:
	.size	mem_cmp, .Lfunc_end0-mem_cmp

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
