n_m_prod:
	.cfi_startproc
	movl	$1, %eax
	cmpl	%esi, %edi
	jge	 .L0
	movslq	%edi, %rcx
	movslq	%esi, %r8
	movq	%rcx, %rax
	notq	%rax
	addq	%r8, %rax
	subq	%rcx, %r8
	movl	%r8d, %r9d
	andl	$7, %r9d
	cmpq	$7, %rax
	jae	 .L1
	movl	$1, %eax
	testq	%r9, %r9
	jne	 .L2
	jmp	 .L0
.L1:
	andq	$-8, %r8
	movl	$1, %eax
	xorl	%edi, %edi
	nopw	(%rax,%rax)
.L3:
	leaq	(%rcx,%rdi), %rsi
	imulq	%rax, %rsi
	leaq	(%rcx,%rdi), %rax
	addq	$1, %rax
	leaq	(%rcx,%rdi), %rdx
	addq	$2, %rdx
	imulq	%rax, %rdx
	imulq	%rsi, %rdx
	leaq	(%rcx,%rdi), %rsi
	addq	$3, %rsi
	leaq	(%rcx,%rdi), %rax
	addq	$4, %rax
	imulq	%rsi, %rax
	leaq	(%rcx,%rdi), %rsi
	addq	$5, %rsi
	imulq	%rax, %rsi
	imulq	%rdx, %rsi
	leaq	(%rcx,%rdi), %rdx
	addq	$6, %rdx
	leaq	(%rcx,%rdi), %rax
	addq	$7, %rax
	imulq	%rdx, %rax
	imulq	%rsi, %rax
	addq	$8, %rdi
	cmpq	%rdi, %r8
	jne	 .L3
	addq	%rdi, %rcx
	testq	%r9, %r9
	je	 .L0
	nopl	(%rax)
.L2:
	imulq	%rcx, %rax
	addq	$1, %rcx
	addq	$-1, %r9
	jne	 .L2
.L0:
	retq