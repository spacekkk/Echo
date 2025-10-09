str_len:
	.cfi_startproc
	cmpb	$0, (%rdi)
	je	 .L0
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L1:
	cmpb	$0, 1(%rdi,%rax)
	leaq	1(%rax), %rax
	jne	 .L1
	retq
.L0:
	xorl	%eax, %eax
	retq