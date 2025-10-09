sum_n_squared:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	leal	1(%rdi), %ecx
	leal	-1(%rdi), %eax
	movl	%edi, %edx
	imulq	%rcx, %rdx
	imulq	%rdx, %rax
	movabsq	$-6148914691236517205, %rdx
	mulq	%rdx
	movq	%rdx, %rax
	shrq	$2, %rax
	imull	%edi, %ecx
	movl	%ecx, %edx
	shrl	$31, %edx
	addl	%ecx, %edx
	sarl	%edx
	leal	(%rdi,%rdi), %ecx
	addl	$1, %ecx
	imull	%edi, %ecx
	movslq	%ecx, %rcx
	imulq	$1431655766, %rcx, %rcx
	movq	%rcx, %rsi
	shrq	$63, %rsi
	shrq	$32, %rcx
	addl	%esi, %ecx
	addl	%edx, %ecx
	addl	%ecx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq