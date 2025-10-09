array_prod:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r9d
	leaq	-1(%r9), %rax
	movl	%r9d, %r8d
	andl	$7, %r8d
	cmpq	$7, %rax
	jae	 .L1
	movl	$1, %eax
	xorl	%esi, %esi
	jmp	 .L2
.L0:
	movl	$1, %eax
	retq
.L1:
	andl	$-8, %r9d
	movl	$1, %eax
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movl	(%rdi,%rsi,4), %ecx
	movl	4(%rdi,%rsi,4), %edx
	imulq	%rax, %rcx
	movl	8(%rdi,%rsi,4), %eax
	imulq	%rdx, %rax
	imulq	%rcx, %rax
	movl	12(%rdi,%rsi,4), %ecx
	movl	16(%rdi,%rsi,4), %edx
	imulq	%rcx, %rdx
	movl	20(%rdi,%rsi,4), %ecx
	imulq	%rdx, %rcx
	imulq	%rax, %rcx
	movl	24(%rdi,%rsi,4), %edx
	movl	28(%rdi,%rsi,4), %eax
	imulq	%rdx, %rax
	imulq	%rcx, %rax
	addq	$8, %rsi
	cmpq	%rsi, %r9
	jne	 .L3
.L2:
	testq	%r8, %r8
	je	 .L4
	leaq	(%rdi,%rsi,4), %rdx
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movl	(%rdx,%rsi,4), %ecx
	imulq	%rcx, %rax
	addq	$1, %rsi
	cmpq	%rsi, %r8
	jne	 .L5
.L4:
	retq