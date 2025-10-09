sum_n_squared:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	leal	1(%rdi), %eax
	imull	%edi, %eax
	leal	(%rdi,%rdi), %ecx
	addl	$1, %ecx
	imull	%eax, %ecx
	movslq	%ecx, %rax
	imulq	$715827883, %rax, %rax
	movq	%rax, %rcx
	shrq	$63, %rcx
	shrq	$32, %rax
	addl	%ecx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq