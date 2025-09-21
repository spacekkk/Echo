	.text
	.file	"ref.c"
	.globl	int_sqrt
	.p2align	4, 0x90
	.type	int_sqrt,@function
int_sqrt:
	testl	%edi, %edi
	js	.LBB0_1
	movl	$-1, %ecx
	movl	$-1, %eax
	.p2align	4, 0x90
.LBB0_3:
	addl	$1, %eax
	subl	%eax, %edi
	addl	%ecx, %edi
	leal	-1(%rcx), %ecx
	jns	.LBB0_3
	retq
.LBB0_1:
	movl	$-1, %eax
	retq
.Lfunc_end0:
	.size	int_sqrt, .Lfunc_end0-int_sqrt

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
