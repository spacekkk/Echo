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
	movl	%edi, %edx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	addl	$1, %eax
	cmpl	$99, %edi
	movl	%edx, %edi
	ja	 .L2
.L1:
	retq
.L0:
	xorl	%eax, %eax
	retq