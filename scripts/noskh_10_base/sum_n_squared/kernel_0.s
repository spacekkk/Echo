sum_n_squared:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	leal	-1(%rdi), %eax
	leal	-2(%rdi), %ecx
	imull	%eax, %ecx
	addl	$1, %ecx
	imull	%edi, %ecx
	movslq	%ecx, %rax
	imulq	$1431655766, %rax, %rax
	movq	%rax, %rcx
	shrq	$63, %rcx
	shrq	$32, %rax
	addl	%ecx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq