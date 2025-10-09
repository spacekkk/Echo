sum_n:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	leal	-1(%rdi), %eax
	leal	-2(%rdi), %ecx
	movslq	%ecx, %rcx
	imulq	%rax, %rcx
	shrq	%rcx
	imull	%eax, %eax
	addl	%edi, %eax
	subl	%ecx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq