	.text
	.file	"ref.c"
	.globl	sum_n_squared
	.p2align	4, 0x90
	.type	sum_n_squared,@function
sum_n_squared:
	xorl	%ecx, %ecx
	testl	%edi, %edi
	cmovsl	%edi, %ecx
	movl	%edi, %eax
	subl	%ecx, %eax
	movl	$1, %esi
	subl	%edi, %esi
	subl	%edi, %esi
	notl	%ecx
	addl	%edi, %ecx
	movq	%rax, %rdx
	imulq	%rcx, %rdx
	leal	-2(%rax), %ecx
	imulq	%rdx, %rcx
	shrq	%rdx
	imull	%esi, %edx
	shrq	%rcx
	imull	$1431655766, %ecx, %ecx
	imull	%edi, %edi
	imull	%edi, %eax
	addl	%edx, %eax
	addl	%ecx, %eax
	retq
.Lfunc_end0:
	.size	sum_n_squared, .Lfunc_end0-sum_n_squared

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
