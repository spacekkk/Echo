n_m_prod:
	.cfi_startproc
	movl	$1, %eax
	movl	%esi, %r8d
	subl	%edi, %r8d
	jle	 .L0
	movslq	%edi, %r10
	cmpl	$7, %r8d
	jg	 .L1
	movslq	%esi, %r8
	movq	%r10, %rax
	notq	%rax
	addq	%r8, %rax
	subq	%r10, %r8
	movl	%r8d, %r9d
	andl	$7, %r9d
	cmpq	$7, %rax
	jae	 .L2
	movl	$1, %eax
	testq	%r9, %r9
	jne	 .L3
	jmp	 .L0
.L1:
	movl	$1, %eax
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nop
.L4:
	leaq	(%r10,%rsi), %rdi
	imulq	%rax, %rdi
	leaq	(%r10,%rsi), %rax
	addq	$7, %rax
	leaq	(%r10,%rsi), %rdx
	addq	$6, %rdx
	imulq	%rax, %rdx
	leaq	(%r10,%rsi), %r9
	addq	$5, %r9
	leaq	(%r10,%rsi), %rax
	addq	$4, %rax
	leaq	(%r10,%rsi), %rcx
	addq	$3, %rcx
	imulq	%rax, %rcx
	imulq	%r9, %rcx
	leaq	(%r10,%rsi), %r9
	addq	$2, %r9
	leaq	(%r10,%rsi), %rax
	addq	$1, %rax
	imulq	%r9, %rax
	imulq	%rdi, %rax
	imulq	%rcx, %rax
	imulq	%rdx, %rax
	addq	$8, %rsi
	leal	8(%rsi), %ecx
	cmpl	%r8d, %ecx
	jle	 .L4
	leal	7(%r8), %esi
	testl	%r8d, %r8d
	cmovnsl	%r8d, %esi
	andl	$-8, %esi
	cmpl	%r8d, %esi
	jge	 .L0
	movslq	%esi, %rsi
	movslq	%r8d, %rdx
nopw	%cs:(%rax,%rax)
	nop
.L5:
	leaq	(%r10,%rsi), %rcx
	imulq	%rcx, %rax
	addq	$1, %rsi
	cmpq	%rdx, %rsi
	jl	 .L5
	jmp	 .L0
.L2:
	andq	$-8, %r8
	movl	$1, %eax
	xorl	%edi, %edi
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L6:
	leaq	(%r10,%rdi), %rsi
	imulq	%rax, %rsi
	leaq	(%r10,%rdi), %rax
	addq	$1, %rax
	leaq	(%r10,%rdi), %rdx
	addq	$2, %rdx
	imulq	%rax, %rdx
	imulq	%rsi, %rdx
	leaq	(%r10,%rdi), %rsi
	addq	$3, %rsi
	leaq	(%r10,%rdi), %rax
	addq	$4, %rax
	imulq	%rsi, %rax
	leaq	(%r10,%rdi), %rsi
	addq	$5, %rsi
	imulq	%rax, %rsi
	imulq	%rdx, %rsi
	leaq	(%r10,%rdi), %rdx
	addq	$6, %rdx
	leaq	(%r10,%rdi), %rax
	addq	$7, %rax
	imulq	%rdx, %rax
	imulq	%rsi, %rax
	addq	$8, %rdi
	cmpq	%rdi, %r8
	jne	 .L6
	addq	%rdi, %r10
	testq	%r9, %r9
	je	 .L0
	nopl	(%rax)
.L3:
	imulq	%r10, %rax
	addq	$1, %r10
	addq	$-1, %r9
	jne	 .L3
.L0:
	retq