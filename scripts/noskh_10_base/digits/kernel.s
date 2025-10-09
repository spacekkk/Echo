digits:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%edi, %edi
	jle	 .L0
	movl	$3435973837, %ecx
	nopl	(%rax,%rax)
.L1:
	addl	$1, %eax
	movl	%edi, %edx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	cmpl	$9, %edi
	movl	%edx, %edi
	ja	 .L1
.L0:
	retq