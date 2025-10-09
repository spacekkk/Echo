n_m_sum:
	.cfi_startproc
	xorl	%eax, %eax
	subl	%edi, %esi
	jle	 .L0
	leal	1(%rdi), %eax
	imull	%esi, %eax
	movl	%esi, %ecx
	imull	%esi, %ecx
	subl	%esi, %ecx
	sarl	%ecx
	subl	%esi, %edi
	addl	%eax, %edi
	addl	%ecx, %edi
	movl	%edi, %eax
.L0:
	retq