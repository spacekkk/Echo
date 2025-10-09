sum_n_squared:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	movl	%edi, %eax
	leal	-1(%rax), %r8d
	leal	-2(%rax), %esi
	movl	%esi, %ecx
	imull	%edi, %ecx
	addl	$1, %ecx
	imull	%r8d, %ecx
	movl	$3, %edx
	subl	%eax, %edx
	subl	%eax, %edx
	imulq	%r8, %rsi
	leal	-3(%rax), %edi
	imulq	%rsi, %rdi
	shrq	%rsi
	imull	%edx, %esi
	shrq	%rdi
	imull	$1431655766, %edi, %edx
	imull	%eax, %eax
	addl	%ecx, %eax
	addl	%esi, %eax
	addl	%edx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq