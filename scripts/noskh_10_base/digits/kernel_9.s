digits:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	movl	$1, %eax
	cmpl	$10, %edi
	jb	 .L1
	movl	$1, %eax
	movl	$3435973837, %ecx
	nopl	(%rax,%rax)
.L2:
	movl	%edi, %edi
	imulq	%rcx, %rdi
	shrq	$35, %rdi
	addl	$1, %eax
	cmpl	$9, %edi
	ja	 .L2
.L1:
	retq
.L0:
	xorl	%eax, %eax
	retq