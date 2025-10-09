n_m_sum:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	%esi, %edi
	jge	 .L0
	movl	%edi, %ecx
	notl	%ecx
	addl	%esi, %ecx
	leal	1(%rdi), %eax
	imull	%ecx, %eax
	subl	%edi, %esi
	addl	$-2, %esi
	imulq	%rcx, %rsi
	shrq	%rsi
	addl	%edi, %eax
	addl	%esi, %eax
.L0:
	retq