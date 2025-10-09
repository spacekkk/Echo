count_each:
	.cfi_startproc
	cmpl	$10, %edi
	jl	 .L0
	movl	$3435973837, %eax
	nopw	(%rax,%rax)
.L1:
	movl	%edi, %ecx
	imulq	%rax, %rcx
	shrq	$35, %rcx
	leal	(%rcx,%rcx), %edx
	leal	(%rdx,%rdx,2), %edx
	subl	%edx, %edi
	movslq	%edi, %rdx
	addl	$1, (%rsi,%rdx,4)
	movl	%ecx, %edi
	cmpl	$9, %ecx
	ja	 .L1
.L0:
	retq