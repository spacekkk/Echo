int_sqrt:
	.cfi_startproc
	movl	%edi, %eax
	sarl	$31, %eax
	retq