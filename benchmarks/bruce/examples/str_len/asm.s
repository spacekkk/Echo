	.text
	.file	"ref.c"
	.globl	str_len
	.p2align	4, 0x90
	.type	str_len,@function
str_len:
	cmpb	$0, (%rdi)
	je	.LBB0_1
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_3:
	cmpb	$0, 1(%rdi,%rax)
	leaq	1(%rax), %rax
	jne	.LBB0_3
	retq
.LBB0_1:
	xorl	%eax, %eax
	retq
.Lfunc_end0:
	.size	str_len, .Lfunc_end0-str_len

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
