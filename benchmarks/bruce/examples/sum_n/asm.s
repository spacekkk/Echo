	.text
	.file	"ref.c"
	.globl	sum_n
	.p2align	4, 0x90
	.type	sum_n,@function
sum_n:
	xorl	%ecx, %ecx
	testl	%edi, %edi
	cmovsl	%edi, %ecx
	movl	%edi, %eax
	subl	%ecx, %eax
	notl	%ecx
	addl	%edi, %ecx
	movq	%rax, %rdx
	imulq	%rcx, %rdx
	shrq	%rdx
	imull	%edi, %eax
	subl	%edx, %eax
	retq
.Lfunc_end0:
	.size	sum_n, .Lfunc_end0-sum_n

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
