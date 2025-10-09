prod_n_squared:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jl	 .L0
	movl	%edi, %r8d
	leaq	-1(%r8), %rax
	movl	%r8d, %ecx
	andl	$7, %ecx
	cmpq	$7, %rax
	jae	 .L1
	movl	$1, %edx
	movl	$1, %eax
	testq	%rcx, %rcx
	jne	 .L2
	jmp	 .L0
.L1:
	andl	$-8, %r8d
	negq	%r8
	movl	$1, %eax
	movl	$8, %edx
	nopw	(%rax,%rax)
.L3:
	leaq	-7(%rdx), %rdi
	imulq	%rdi, %rax
	leaq	-6(%rdx), %rsi
	imulq	%rsi, %rdi
	imulq	%rax, %rdi
	leaq	-5(%rdx), %rax
	imulq	%rax, %rsi
	imulq	%rax, %rsi
	imulq	%rdi, %rsi
	leaq	-4(%rdx), %rdi
	imulq	%rdi, %rdi
	leaq	-3(%rdx), %rax
	imulq	%rax, %rdi
	imulq	%rax, %rdi
	imulq	%rsi, %rdi
	leaq	-2(%rdx), %rax
	imulq	%rax, %rax
	leaq	-1(%rdx), %rsi
	imulq	%rsi, %rax
	imulq	%rsi, %rax
	imulq	%rdx, %rax
	imulq	%rdi, %rax
	imulq	%rdx, %rax
	leaq	(%r8,%rdx), %rsi
	addq	$8, %rsi
	addq	$8, %rdx
	cmpq	$8, %rsi
	jne	 .L3
	addq	$-7, %rdx
	testq	%rcx, %rcx
	je	 .L0
	nopw	(%rax,%rax)
.L2:
	imulq	%rdx, %rax
	imulq	%rdx, %rax
	addq	$1, %rdx
	addq	$-1, %rcx
	jne	 .L2
.L0:
	retq