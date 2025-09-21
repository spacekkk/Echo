	.text
	.file	"ref.c"
	.globl	digits
	.p2align	4, 0x90
	.type	digits,@function
digits:
	xorl	%eax, %eax
	testl	%edi, %edi
	jle	.LBB0_3
	movl	$3435973837, %ecx
	.p2align	4, 0x90
.LBB0_2:
	addl	$1, %eax
	movl	%edi, %edx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	cmpl	$9, %edi
	movl	%edx, %edi
	ja	.LBB0_2
.LBB0_3:
	retq
.Lfunc_end0:
	.size	digits, .Lfunc_end0-digits

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
