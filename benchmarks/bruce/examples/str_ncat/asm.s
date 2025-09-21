	.text
	.file	"ref.c"
	.globl	str_ncat
	.p2align	4, 0x90
	.type	str_ncat,@function
str_ncat:
	.p2align	4, 0x90
.LBB0_1:
	cmpb	$0, (%rdi)
	leaq	1(%rdi), %rdi
	jne	.LBB0_1
	movb	(%rsi), %al
	movl	$1, %ecx
	.p2align	4, 0x90
.LBB0_3:
	movb	%al, -2(%rdi,%rcx)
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
	.size	str_ncat, .Lfunc_end0-str_ncat

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
