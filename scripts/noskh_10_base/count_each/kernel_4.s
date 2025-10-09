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
	leal	(%rcx,%rcx), %edx
	leal	(%rdx,%rdx,4), %edx
	movl	%edi, %eax
	subl	%edx, %eax
	cltq
	addl	$1, (%rsi,%rax,4)
	cmpl	$9, %edi
	movl	%ecx, %edi
	jg	 .L1
.L0:
	retq