	.text
	.file	"ref.c"
	.globl	length
	.p2align	4, 0x90
	.type	length,@function
length:
	movl	%esi, %eax
	retq
.Lfunc_end0:
	.size	length, .Lfunc_end0-length

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
