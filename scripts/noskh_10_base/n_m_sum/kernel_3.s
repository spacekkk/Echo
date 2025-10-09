n_m_sum:
	.cfi_startproc
	xorl	%eax, %eax
	subl	%edi, %esi
	jle	 .L0
	leal	1(%rdi), %eax
	imull	%esi, %eax
	leal	-1(%rsi), %ecx
	imull	%esi, %ecx
	movl	%ecx, %edx
	shrl	$31, %edx
	addl	%ecx, %edx
	sarl	%edx
	addl	%edi, %eax
	addl	%edx, %eax
.L0:
	retq