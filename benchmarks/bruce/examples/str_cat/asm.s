	.text
	.file	"ref.c"
	.globl	str_cat
	.p2align	4, 0x90
	.type	str_cat,@function
str_cat:
	.p2align	4, 0x90
.LBB0_1:
	cmpb	$0, (%rdi)
	leaq	1(%rdi), %rdi
	jne	.LBB0_1
	movb	(%rsi), %cl
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_3:
	movb	%cl, -1(%rdi,%rax)
	movzbl	1(%rsi,%rax), %ecx
	addq	$1, %rax
	testb	%cl, %cl
	jne	.LBB0_3
	retq
.Lfunc_end0:
	.size	str_cat, .Lfunc_end0-str_cat

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
