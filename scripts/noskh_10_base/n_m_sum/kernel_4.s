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
	movslq	%edx, %rdx
	movslq	%ecx, %rcx
	imulq	%rdx, %rcx
	shrq	%rcx
	addl	%edi, %eax
	addl	%ecx, %eax
.L0:
	retq