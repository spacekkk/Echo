int_sqrt:
	.cfi_startproc
	testl	%edi, %edi
	js	 .L0
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L1:
	addl	%eax, %edi
	addl	%eax, %edi
	addl	$-1, %edi
	leal	(%rdi,%rax), %ecx
	addl	%eax, %ecx
	addl	$-1, %eax
	addl	$-2, %ecx
	jns	 .L1
	notl	%eax
	retq
.L0:
	movl	$4294967295, %eax
	retq