matmul:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, -40(%rsp)
	movq	%rdi, -48(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r8d, %r8d
	jle	 .L0
	testl	%r9d, %r9d
	jle	 .L0
	movl	%r8d, %eax
	movl	%r9d, %r8d
	movl	%ecx, %ecx
	movq	%rcx, -24(%rsp)
	movl	%r8d, %r11d
	andl	$-2, %r11d
	movq	-48(%rsp), %rcx
	addq	$4, %rcx
	leaq	(,%r8,4), %rsi
	movq	%rsi, -32(%rsp)
	leaq	(,%rax,8), %rbx
	xorl	%r13d, %r13d
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movq	-16(%rsp), %r13
	addq	$1, %r13
	addq	-32(%rsp), %rcx
	cmpq	-24(%rsp), %r13
	je	 .L0
.L1:
	movq	%r13, %rsi
	imulq	%r8, %rsi
	movq	%rsi, -8(%rsp)
	movq	%r13, -16(%rsp)
	imulq	%rax, %r13
	movq	-40(%rsp), %rsi
	xorl	%r10d, %r10d
	jmp	 .L2
	nopl	(%rax,%rax)
.L7:
	leaq	(%r10,%r13), %rdi
	movl	%r14d, (%rdx,%rdi,4)
	addq	$1, %r10
	addq	$4, %rsi
	cmpq	%rax, %r10
	je	 .L3
.L2:
	xorl	%r15d, %r15d
	cmpl	$1, %r9d
	jne	 .L4
	xorl	%r14d, %r14d
	jmp	 .L5
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movq	%rsi, %rbp
	xorl	%r14d, %r14d
nopw	%cs:(%rax,%rax)
.L6:
	movl	(%rbp), %r12d
	imull	-4(%rcx,%r15,4), %r12d
	addl	%r14d, %r12d
	movl	(%rbp,%rax,4), %r14d
	imull	(%rcx,%r15,4), %r14d
	addl	%r12d, %r14d
	addq	$2, %r15
	addq	%rbx, %rbp
	cmpq	%r15, %r11
	jne	 .L6
.L5:
	testb	$1, %r8b
	je	 .L7
	movq	-8(%rsp), %rdi
	leaq	(%r15,%rdi), %r12
	imulq	%rax, %r15
	addq	%r10, %r15
	movq	-40(%rsp), %rdi
	movl	(%rdi,%r15,4), %edi
	movq	-48(%rsp), %rbp
	imull	(%rbp,%r12,4), %edi
	addl	%edi, %r14d
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq