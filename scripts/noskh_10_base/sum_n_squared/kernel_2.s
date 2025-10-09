sum_n_squared:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	leal	-1(%rdi), %edx
	leal	-2(%rdi), %r8d
	movl	%edi, %eax
	imulq	%rdx, %rax
	shrq	%rax
	movl	%edx, %esi
	imull	%edi, %esi
	leal	(%rdi,%rdi), %ecx
	addl	$-1, %ecx
	imull	%esi, %ecx
	movslq	%ecx, %rcx
	imulq	$715827883, %rcx, %rcx
	movq	%rcx, %rsi
	shrq	$63, %rsi
	shrq	$32, %rcx
	addl	%esi, %ecx
	leal	(%rcx,%rcx,2), %ecx
	imull	%edi, %r8d
	imull	%r8d, %edx
	imull	%edi, %eax
	subl	%edx, %eax
	addl	%ecx, %eax
	addl	%r8d, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq