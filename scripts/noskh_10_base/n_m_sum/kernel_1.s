n_m_sum:
	.cfi_startproc
	xorl	%eax, %eax
	movl	%esi, %ecx
	subl	%edi, %ecx
	jle	 .L0
	movl	%edi, %edx
	notl	%edx
	addl	%esi, %edx
	leal	1(%rdi), %eax
	imull	%edx, %eax
	addl	$-2, %ecx
	imull	%edx, %ecx
	movl	%ecx, %edx
	shrl	$31, %edx
	addl	%ecx, %edx
	sarl	%edx
	addl	%edi, %eax
	addl	%edx, %eax
.L0:
	retq