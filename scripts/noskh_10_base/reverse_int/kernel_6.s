reverse_int:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%edi, %edi
	jle	 .L0
	movl	$3435973837, %ecx
	nopl	(%rax,%rax)
.L1:
	movl	%edi, %edx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	subl	%edx, %eax
	leal	(%rax,%rax,4), %eax
	leal	(%rdi,%rax,2), %eax
	cmpl	$9, %edi
	movl	%edx, %edi
	ja	 .L1
.L0:
	retq