	.text
	.file	"ref.c"
	.globl	str_cmp
	.p2align	4, 0x90
	.type	str_cmp,@function
str_cmp:
	movb	(%rdi), %r8b
	testb	%r8b, %r8b
	je	.LBB0_1
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	.p2align	4, 0x90
.LBB0_3:
	movsbl	(%rsi,%rax), %edx
	testl	%edx, %edx
	je	.LBB0_5
	movsbl	%r8b, %ecx
	subl	%edx, %ecx
	testl	%r9d, %r9d
	cmovel	%ecx, %r9d
	movzbl	1(%rdi,%rax), %r8d
	addq	$1, %rax
	testb	%r8b, %r8b
	jne	.LBB0_3
.LBB0_5:
	xorl	%edx, %edx
	movl	$1, %eax
	testl	%r9d, %r9d
	setne	%cl
	jle	.LBB0_6
	retq
.LBB0_1:
	xorl	%eax, %eax
	retq
.LBB0_6:
	movb	%cl, %dl
	negl	%edx
	movl	%edx, %eax
	retq
.Lfunc_end0:
	.size	str_cmp, .Lfunc_end0-str_cmp

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
