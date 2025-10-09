sum_n:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	leal	1(%rdi), %ecx
	imull	%edi, %ecx
	movl	%ecx, %eax
	shrl	$31, %eax
	addl	%ecx, %eax
	sarl	%eax
	retq
.L0:
	xorl	%eax, %eax
	retq