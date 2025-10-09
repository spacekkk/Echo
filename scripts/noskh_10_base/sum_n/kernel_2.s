sum_n:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	leal	-1(%rdi), %ecx
	movl	$2, %eax
	subl	%edi, %eax
	imull	%ecx, %eax
	imull	%ecx, %ecx
	shrl	%ecx
	addl	%edi, %eax
	addl	%ecx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq