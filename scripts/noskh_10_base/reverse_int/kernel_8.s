reverse_int:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%edi, %edi
	jle	 .L0
	movl	$3435973837, %r8d
	nopl	(%rax)
.L1:
	movl	%edi, %edx
	imulq	%r8, %rdx
	shrq	$35, %rdx
	leal	(%rdx,%rdx), %esi
	leal	(%rsi,%rsi,4), %esi
	movl	%edi, %ecx
	subl	%esi, %ecx
	leal	(%rax,%rax,4), %eax
	leal	(%rcx,%rax,2), %eax
	cmpl	$9, %edi
	movl	%edx, %edi
	ja	 .L1
.L0:
	retq