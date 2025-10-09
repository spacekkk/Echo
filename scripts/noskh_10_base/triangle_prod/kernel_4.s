triangle_prod:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jb	 .L0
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
	imulq	%rax, %rdi
	leaq	-6(%rdx), %rax
	leaq	-5(%rdx), %rsi
	imulq	%rsi, %rax
	imulq	%rdi, %rax
	leaq	-4(%rdx), %rsi
	leaq	-3(%rdx), %rdi
	imulq	%rdi, %rsi
	leaq	-2(%rdx), %rdi
	imulq	%rsi, %rdi
	imulq	%rax, %rdi
	leaq	-1(%rdx), %rax
	imulq	%rdx, %rax
	imulq	%rdi, %rax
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
	addq	$1, %rdx
	addq	$-1, %rcx
	jne	 .L2
.L0:
	retq