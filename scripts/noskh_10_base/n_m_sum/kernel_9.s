n_m_sum:
	.cfi_startproc
	xorl	%eax, %eax
	movl	%esi, %ecx
	subl	%edi, %ecx
	jle	 .L0
	leal	1(%rcx), %edx
	imull	%esi, %edx
	leal	-1(%rcx), %esi
	imull	%ecx, %esi
	movl	%esi, %eax
	shrl	$31, %eax
	addl	%esi, %eax
	sarl	%eax
	addl	%edx, %eax
.L0:
	retq