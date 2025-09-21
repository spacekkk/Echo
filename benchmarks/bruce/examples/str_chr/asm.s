	.text
	.file	"ref.c"
	.globl	str_chr
	.p2align	4, 0x90
	.type	str_chr,@function
str_chr:
	movb	(%rdi), %cl
	testb	%cl, %cl
	je	.LBB0_4
	movq	%rdi, %rax
	.p2align	4, 0x90
.LBB0_2:
	cmpb	%sil, %cl
	je	.LBB0_5
	movzbl	1(%rax), %ecx
	addq	$1, %rax
	testb	%cl, %cl
	jne	.LBB0_2
.LBB0_4:
	xorl	%eax, %eax
.LBB0_5:
	retq
.Lfunc_end0:
	.size	str_chr, .Lfunc_end0-str_chr

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
