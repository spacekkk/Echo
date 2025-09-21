	.text
	.file	"ref.c"
	.globl	str_rchr
	.p2align	4, 0x90
	.type	str_rchr,@function
str_rchr:
	movb	(%rdi), %cl
	xorl	%eax, %eax
	testb	%cl, %cl
	je	.LBB0_3
	.p2align	4, 0x90
.LBB0_1:
	cmpb	%sil, %cl
	cmoveq	%rdi, %rax
	movzbl	1(%rdi), %ecx
	addq	$1, %rdi
	testb	%cl, %cl
	jne	.LBB0_1
.LBB0_3:
	retq
.Lfunc_end0:
	.size	str_rchr, .Lfunc_end0-str_rchr

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
