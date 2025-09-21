	.text
	.file	"ref.c"
	.globl	str_cpy
	.p2align	4, 0x90
	.type	str_cpy,@function
str_cpy:
	movb	(%rsi), %al
	testb	%al, %al
	je	.LBB0_3
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB0_2:
	movb	%al, (%rdi,%rcx)
	movzbl	1(%rsi,%rcx), %eax
	addq	$1, %rcx
	testb	%al, %al
	jne	.LBB0_2
.LBB0_3:
	retq
.Lfunc_end0:
	.size	str_cpy, .Lfunc_end0-str_cpy

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
