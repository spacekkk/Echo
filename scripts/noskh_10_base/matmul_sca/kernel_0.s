matmul_sca:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, -32(%rsp)
	movq	%rdi, -40(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r8d, %r8d
	jle	 .L0
	movl	%r8d, %r11d
	movl	%ecx, %r8d
	movl	%r8d, %r9d
	andl	$-2, %r9d
	leaq	(,%r11,8), %r10
	movq	-40(%rsp), %rax
	addq	$4, %rax
	leaq	(,%r8,4), %rsi
	movq	%rsi, -24(%rsp)
	xorl	%esi, %esi
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movq	-16(%rsp), %rsi
	addq	$1, %rsi
	addq	-24(%rsp), %rax
	cmpq	%r8, %rsi
	je	 .L0
.L1:
	movq	%rsi, %r13
	imulq	%r11, %r13
	movq	%rsi, -16(%rsp)
	imulq	%r8, %rsi
	movq	%rsi, -8(%rsp)
	movq	-32(%rsp), %rsi
	xorl	%ebp, %ebp
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L7:
	addq	$1, %rbp
	addq	$4, %rsi
	cmpq	%r11, %rbp
	je	 .L3
.L2:
	movq	%rbp, %r14
	addq	%r13, %r14
	movl	$0, (%rdx,%r14,4)
	xorl	%r15d, %r15d
	cmpl	$1, %ecx
	jne	 .L4
	xorl	%r12d, %r12d
	jmp	 .L5
	nopl	(%rax,%rax)
.L4:
	movq	%rsi, %rbx
	xorl	%r12d, %r12d
nopw	%cs:(%rax,%rax)
.L6:
	movl	(%rbx), %edi
	imull	-4(%rax,%r12,4), %edi
	addl	%r15d, %edi
	movl	%edi, (%rdx,%r14,4)
	movl	(%rbx,%r11,4), %r15d
	imull	(%rax,%r12,4), %r15d
	addl	%edi, %r15d
	movl	%r15d, (%rdx,%r14,4)
	addq	$2, %r12
	addq	%r10, %rbx
	cmpq	%r12, %r9
	jne	 .L6
.L5:
	testb	$1, %r8b
	je	 .L7
	movq	%r12, %rdi
	imulq	%r11, %rdi
	addq	-8(%rsp), %r12
	addq	%rbp, %rdi
	movq	-32(%rsp), %rbx
	movl	(%rbx,%rdi,4), %edi
	movq	-40(%rsp), %rbx
	imull	(%rbx,%r12,4), %edi
	addl	%edi, %r15d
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