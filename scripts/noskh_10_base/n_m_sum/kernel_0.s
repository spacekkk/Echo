n_m_sum:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	%esi, %edi
	jge	 .L0
	leal	1(%rsi), %eax
	imull	%esi, %eax
	movl	%edi, %ecx
	notl	%ecx
	imull	%edi, %ecx
	addl	%eax, %ecx
	movl	%ecx, %eax
	shrl	$31, %eax
	addl	%ecx, %eax
	sarl	%eax
.L0:
	retq