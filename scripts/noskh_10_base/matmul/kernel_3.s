matmul:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$56, %rsp
	movl	%r8d, 4(%rsp)
	movq	%rsi, 16(%rsp)
	movq	%rdi, 8(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r9d, %r9d
	jle	 .L0
	movl	%r9d, %r11d
	movl	4(%rsp), %eax
	testl	%eax, %eax
	jle	 .L1
	movl	%eax, %r8d
	movl	%ecx, %eax
	movq	%rax, 32(%rsp)
	movl	%r8d, %ecx
	andl	$-2, %ecx
	movq	8(%rsp), %rax
	addq	$4, %rax
	leaq	(,%r8,4), %rsi
	movq	%rsi, 24(%rsp)
	leaq	(,%r11,8), %rbx
	xorl	%esi, %esi
	jmp	 .L2
	nop
.L4:
	movq	40(%rsp), %rsi
	addq	$1, %rsi
	addq	24(%rsp), %rax
	cmpq	32(%rsp), %rsi
	je	 .L0
.L2:
	movq	%rsi, %r12
	imulq	%r11, %r12
	movq	%rsi, 40(%rsp)
	imulq	%r8, %rsi
	movq	%rsi, 48(%rsp)
	movq	16(%rsp), %rsi
	xorl	%r10d, %r10d
	movl	4(%rsp), %r9d
	jmp	 .L3
	nopl	(%rax)
.L8:
	addq	$1, %r10
	addq	$4, %rsi
	cmpq	%r11, %r10
	je	 .L4
.L3:
	leaq	(%r10,%r12), %r14
	movl	$0, (%rdx,%r14,4)
	xorl	%r15d, %r15d
	cmpl	$1, %r9d
	jne	 .L5
	xorl	%r13d, %r13d
	jmp	 .L6
	nopw	(%rax,%rax)
.L5:
	movq	%rsi, %rbp
	xorl	%r13d, %r13d
nopw	%cs:(%rax,%rax)
.L7:
	movl	(%rbp), %edi
	imull	-4(%rax,%r13,4), %edi
	addl	%r15d, %edi
	movl	%edi, (%rdx,%r14,4)
	movl	(%rbp,%r11,4), %r15d
	imull	(%rax,%r13,4), %r15d
	addl	%edi, %r15d
	movl	%r15d, (%rdx,%r14,4)
	addq	$2, %r13
	addq	%rbx, %rbp
	cmpq	%r13, %rcx
	jne	 .L7
.L6:
	testb	$1, %r8b
	je	 .L8
	movq	48(%rsp), %rdi
	leaq	(%rdi,%r13), %r9
	imulq	%r11, %r13
	addq	%r10, %r13
	movq	16(%rsp), %rbp
	movl	(%rbp,%r13,4), %ebp
	movq	8(%rsp), %rdi
	imull	(%rdi,%r9,4), %ebp
	movl	4(%rsp), %r9d
	addl	%ebp, %r15d
	movl	%r15d, (%rdx,%r14,4)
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