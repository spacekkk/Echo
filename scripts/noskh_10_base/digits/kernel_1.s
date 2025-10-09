digits:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%edi, %edi
	jle	 .L0
nopw	%cs:(%rax,%rax)
.L1:
	addl	$1, %eax
	movslq	%edi, %rcx
	imulq	$1717986919, %rcx, %rdi
	movq	%rdi, %rdx
	shrq	$63, %rdx
	sarq	$34, %rdi
	addl	%edx, %edi
	cmpl	$99, %ecx
	jg	 .L1
.L0:
	retq