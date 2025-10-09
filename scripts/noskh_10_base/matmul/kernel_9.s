matmul:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movl	%r8d, -52(%rsp)
	movq	%rsi, -40(%rsp)
	movq	%rdi, -48(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$0, -52(%rsp)
	jle	 .L0
	testl	%r9d, %r9d
	jle	 .L0
	movl	%r9d, %eax
	movl	-52(%rsp), %r8d
	movl	%ecx, %ecx
	movq	%rcx, -24(%rsp)
	movl	%r8d, %r11d
	andl	$-2, %r11d
	movq	-48(%rsp), %rcx
	addq	$4, %rcx
	leaq	(,%r8,4), %rsi
	movq	%rsi, -32(%rsp)
	leaq	(,%rax,8), %rbx
	xorl	%esi, %esi
	jmp	 .L1
	nopl	(%rax)
.L3:
	movq	-16(%rsp), %rsi
	addq	$1, %rsi
	addq	-32(%rsp), %rcx
	cmpq	-24(%rsp), %rsi
	je	 .L0
.L1:
	movq	%rsi, %r12
	imulq	%rax, %r12
	movq	%rsi, -16(%rsp)
	imulq	%r8, %rsi
	movq	%rsi, -8(%rsp)
	movq	-40(%rsp), %rsi
	xorl	%r10d, %r10d
	jmp	 .L2
	nopl	(%rax,%rax)
.L7:
	addq	$1, %r10
	addq	$4, %rsi
	cmpq	%rax, %r10
	je	 .L3
.L2:
	leaq	(%r10,%r12), %r14
	movl	$0, (%rdx,%r14,4)
	cmpl	$1, -52(%rsp)
	jne	 .L4
	xorl	%r15d, %r15d
	xorl	%r13d, %r13d
	jmp	 .L5
	nopl	(%rax,%rax)
.L4:
	xorl	%r15d, %r15d
	movq	%rsi, %rbp
	xorl	%r13d, %r13d
	nopl	(%rax)
.L6:
	movl	(%rbp), %edi
	imull	-4(%rcx,%r13,4), %edi
	addl	%r15d, %edi
	movl	%edi, (%rdx,%r14,4)
	movl	(%rbp,%rax,4), %r15d
	imull	(%rcx,%r13,4), %r15d
	addl	%edi, %r15d
	movl	%r15d, (%rdx,%r14,4)
	addq	$2, %r13
	addq	%rbx, %rbp
	cmpq	%r13, %r11
	jne	 .L6
.L5:
	testb	$1, %r8b
	je	 .L7
	movq	-8(%rsp), %rdi
	leaq	(%rdi,%r13), %r9
	imulq	%rax, %r13
	addq	%r10, %r13
	movq	-40(%rsp), %rbp
	movl	(%rbp,%r13,4), %ebp
	movq	-48(%rsp), %rdi
	imull	(%rdi,%r9,4), %ebp
	addl	%ebp, %r15d
	movl	%r15d, (%rdx,%r14,4)
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq