sum_n_squared:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	leal	-1(%rdi), %eax
	leal	-2(%rdi), %ecx
	imull	%eax, %ecx
	leal	1(%rdi), %eax
	imull	%edi, %eax
	leal	(%rdi,%rdi), %edx
	addl	$1, %edx
	imull	%eax, %edx
	movslq	%edx, %rax
	imulq	$715827883, %rax, %rdx
	movq	%rdx, %rax
	shrq	$63, %rax
	shrq	$32, %rdx
	addl	%eax, %edx
	movl	%ecx, %esi
	shrl	$31, %esi
	addl	%ecx, %esi
	sarl	%esi
	imull	$1431655766, %edi, %eax
	addl	$-2, %eax
	sarl	%eax
	addl	%esi, %eax
	addl	%edx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq