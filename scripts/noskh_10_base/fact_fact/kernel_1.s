fact_fact:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jl	 .L0
	movl	$1, %r8d
	movl	%edi, %edx
	movl	$1, %eax
	je	 .L1
	movl	$1, %eax
	movq	%rdx, %rsi
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	imulq	%rsi, %rax
	leaq	-1(%rsi), %rcx
	cmpq	$3, %rsi
	movq	%rcx, %rsi
	ja	 .L2
	cmpl	$2, %edi
	jl	 .L0
.L1:
	addl	$-1, %edi
	nopl	(%rax)
.L3:
	movq	%rdi, %rcx
	imulq	%rdx, %rcx
	cmpl	$2, %edx
	cmoveq	%r8, %rcx
	imulq	%rcx, %rax
	addq	$-2, %rdx
	leal	2(%rdx), %ecx
	addq	$-2, %rdi
	cmpl	$3, %ecx
	ja	 .L3
.L0:
	retq