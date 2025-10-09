sum_n:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	leal	-1(%rdi), %eax
	leal	-2(%rdi), %ecx
	imull	%eax, %ecx
	imull	%eax, %eax
	movl	%ecx, %edx
	shrl	$31, %edx
	addl	%ecx, %edx
	sarl	%edx
	addl	%edi, %eax
	subl	%edx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq