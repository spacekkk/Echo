last_elem:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	addl	$-1, %esi
	movl	(%rdi,%rsi,4), %eax
	retq
.L0:
	xorl	%eax, %eax
	retq