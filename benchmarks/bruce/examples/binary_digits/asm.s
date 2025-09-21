	.text
	.file	"ref.c"
	.globl	binary_digits
	.p2align	4, 0x90
	.type	binary_digits,@function
binary_digits:
	movl	$1, %eax
	cmpl	$2, %edi
	jl	.LBB0_3
	movl	$1, %eax
	movl	%edi, %ecx
	.p2align	4, 0x90
.LBB0_2:
	addl	$1, %eax
	shrl	%ecx
	cmpl	$3, %edi
	movl	%ecx, %edi
	ja	.LBB0_2
.LBB0_3:
	retq
.Lfunc_end0:
	.size	binary_digits, .Lfunc_end0-binary_digits

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
