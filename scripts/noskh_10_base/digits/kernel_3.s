digits:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	$10, %edi
	jl	 .L0
	xorl	%eax, %eax
	movl	$3435973837, %ecx
	nop
.L1:
	addl	$1, %eax
	movl	%edi, %edx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	cmpl	$99, %edi
	movl	%edx, %edi
	ja	 .L1
.L0:
	retq