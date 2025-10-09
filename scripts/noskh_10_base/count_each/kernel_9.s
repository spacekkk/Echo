count_each:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	movl	$3435973837, %r8d
	nopw	(%rax,%rax)
.L1:
	movl	%edi, %ecx
	imulq	%r8, %rcx
	shrq	$35, %rcx
	leal	(,%rcx,8), %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	addl	%edi, %eax
	cltq
	addl	$1, (%rsi,%rax,4)
	movl	%ecx, %edi
	cmpl	$9, %ecx
	ja	 .L1
.L0:
	retq