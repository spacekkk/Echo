n_m_sum:
	.cfi_startproc
	xorl	%eax, %eax
	subl	%edi, %esi
	jle	 .L0
	leal	1(%rdi), %ecx
	imull	%esi, %ecx
	addl	%edi, %ecx
	leal	-1(%rsi), %edx
	imull	%esi, %edx
	movl	%edx, %eax
	shrl	$31, %eax
	addl	%edx, %eax
	sarl	%eax
	addl	%ecx, %eax
.L0:
	retq