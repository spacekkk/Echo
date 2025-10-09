n_m_sum:
	.cfi_startproc
	xorl	%eax, %eax
	subl	%edi, %esi
	jle	 .L0
	addl	$1, %edi
	imull	%esi, %edi
	leal	-1(%rsi), %ecx
	imull	%esi, %ecx
	movl	%ecx, %eax
	shrl	$31, %eax
	addl	%ecx, %eax
	sarl	%eax
	addl	%edi, %eax
.L0:
	retq