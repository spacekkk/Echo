	.text
	.file	"ref.c"
	.globl	str_ncmp
	.p2align	4, 0x90
	.type	str_ncmp,@function
str_ncmp:
	movb	(%rdi), %r8b
	testb	%r8b, %r8b
	je	.LBB0_1
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	.p2align	4, 0x90
.LBB0_3:
	movsbl	(%rsi,%rax), %ecx
	testl	%ecx, %ecx
	je	.LBB0_6
	cmpl	%edx, %eax
	jge	.LBB0_6
	movsbl	%r8b, %r8d
	subl	%ecx, %r8d
	testl	%r9d, %r9d
	cmovel	%r8d, %r9d
	movzbl	1(%rdi,%rax), %r8d
	addq	$1, %rax
	testb	%r8b, %r8b
	jne	.LBB0_3
.LBB0_6:
	xorl	%edx, %edx
	movl	$1, %eax
	testl	%r9d, %r9d
	setne	%cl
	jle	.LBB0_7
	retq
.LBB0_1:
	xorl	%eax, %eax
	retq
.LBB0_7:
	movb	%cl, %dl
	negl	%edx
	movl	%edx, %eax
	retq
.Lfunc_end0:
	.size	str_ncmp, .Lfunc_end0-str_ncmp

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
