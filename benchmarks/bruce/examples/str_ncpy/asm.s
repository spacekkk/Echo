	.text
	.file	"ref.c"
	.globl	str_ncpy
	.p2align	4, 0x90
	.type	str_ncpy,@function
str_ncpy:
	movb	(%rsi), %al
	testb	%al, %al
	je	.LBB0_5
	testl	%edx, %edx
	jle	.LBB0_5
	movl	$1, %ecx
	.p2align	4, 0x90
.LBB0_3:
	movb	%al, -1(%rdi,%rcx)
	movzbl	(%rsi,%rcx), %eax
	testb	%al, %al
	je	.LBB0_5
	leaq	1(%rcx), %r8
	cmpl	%edx, %ecx
	movq	%r8, %rcx
	jl	.LBB0_3
.LBB0_5:
	retq
.Lfunc_end0:
	.size	str_ncpy, .Lfunc_end0-str_ncpy

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
