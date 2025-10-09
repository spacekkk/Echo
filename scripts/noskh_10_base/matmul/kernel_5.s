matmul:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$56, %rsp
	movq	%rsi, 16(%rsp)
	movq	%rdi, 8(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r8d, %r8d
	jle	 .L0
	movl	%r8d, %r11d
	testl	%r9d, %r9d
	jle	 .L1
	movl	%r9d, %r8d
	movl	%ecx, %eax
	movq	%rax, 32(%rsp)
	movl	%r8d, %ecx
	andl	$-2, %ecx
	movq	8(%rsp), %rax
	addq	$4, %rax
	leaq	(,%r8,4), %rsi
	movq	%rsi, 24(%rsp)
	leaq	(,%r11,8), %rbx
	xorl	%r13d, %r13d
	jmp	 .L2
	nopl	(%rax,%rax)
.L4:
	movq	40(%rsp), %r13
	addq	$1, %r13
	addq	24(%rsp), %rax
	cmpq	32(%rsp), %r13
	je	 .L0
.L2:
	movq	%r13, %rsi
	imulq	%r8, %rsi
	movq	%rsi, 48(%rsp)
	movq	%r13, 40(%rsp)
	imulq	%r11, %r13
	movq	16(%rsp), %rsi
	xorl	%r10d, %r10d
	jmp	 .L3
	nopl	(%rax,%rax)
.L8:
	leaq	(%r10,%r13), %rdi
	movl	%r14d, (%rdx,%rdi,4)
	addq	$1, %r10
	addq	$4, %rsi
	cmpq	%r11, %r10
	je	 .L4
.L3:
	xorl	%r15d, %r15d
	cmpl	$1, %r9d
	jne	 .L5
	xorl	%r14d, %r14d
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movq	%rsi, %rbp
	xorl	%r14d, %r14d
nopw	%cs:(%rax,%rax)
.L7:
	movl	(%rbp), %r12d
	imull	-4(%rax,%r15,4), %r12d
	addl	%r14d, %r12d
	movl	(%rbp,%r11,4), %r14d
	imull	(%rax,%r15,4), %r14d
	addl	%r12d, %r14d
	addq	$2, %r15
	addq	%rbx, %rbp
	cmpq	%r15, %rcx
	jne	 .L7
.L6:
	testb	$1, %r8b
	je	 .L8
	movq	48(%rsp), %rdi
	leaq	(%r15,%rdi), %r12
	imulq	%r11, %r15
	addq	%r10, %r15
	movq	16(%rsp), %rdi
	movl	(%rdi,%r15,4), %edi
	movq	8(%rsp), %rbp
	imull	(%rbp,%r12,4), %edi
	addl	%edi, %r14d
	jmp	 .L8
.L1:
	movl	%ecx, %ecx
	imulq	%r11, %rcx
	shlq	$2, %rcx
	movq	%rdx, %rdi
	xorl	%esi, %esi
	movq	%rcx, %rdx
	callq	 .L0
.L0:
	addq	$56, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq