digits:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%edi, %edi
	jle	 .L0
	movl	$3435973837, %ecx
	nopl	(%rax,%rax)
.L1:
	addl	$1, %eax
	movl	%edi, %edi
	imulq	%rcx, %rdi
	shrq	$35, %rdi
	cmpl	$9, %edi
	ja	 .L1
.L0:
	retq