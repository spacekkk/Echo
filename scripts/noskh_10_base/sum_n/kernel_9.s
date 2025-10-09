sum_n:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	leal	-1(%rdi), %eax
	leal	-2(%rdi), %ecx
	imull	%eax, %ecx
	imull	%eax, %eax
	sarl	%ecx
	addl	%edi, %eax
	subl	%ecx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq