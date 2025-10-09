n_m_sum:
	.cfi_startproc
	xorl	%eax, %eax
	movl	%edi, %ecx
	subl	%esi, %ecx
	jle	 .L0
	movl	%edi, %edx
	notl	%edx
	addl	%esi, %edx
	leal	1(%rdi), %eax
	imull	%edx, %eax
	addl	$-2, %ecx
	imull	%edx, %ecx
	sarl	%ecx
	addl	%edi, %eax
	addl	%ecx, %eax
.L0:
	retq