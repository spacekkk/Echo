	.text
	.file	"ref.c"
	.globl	last_elem
	.p2align	4, 0x90
	.type	last_elem,@function
last_elem:
	testl	%esi, %esi
	jle	.LBB0_1
	movl	%esi, %eax
	movl	-4(%rdi,%rax,4), %eax
	retq
.LBB0_1:
	xorl	%eax, %eax
	retq
.Lfunc_end0:
	.size	last_elem, .Lfunc_end0-last_elem

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
