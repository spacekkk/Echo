matmul_sca:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$72, %rsp
	movq	%rdx, 24(%rsp)
	movq	%rsi, 8(%rsp)
	movq	%rdi, 16(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r9d, %r9d
	jle	 .L0
	movl	%r9d, %r15d
	testl	%r8d, %r8d
	jle	 .L1
	movl	128(%rsp), %r10d
	movl	%r8d, %r13d
	movl	%ecx, %eax
	movq	%rax, 40(%rsp)
	movl	%r13d, %ecx
	andl	$-2, %ecx
	movq	8(%rsp), %rax
	leaq	4(%rax), %rbx
	leaq	(,%r13,4), %rax
	movq	%rax, 32(%rsp)
	leaq	(,%r15,8), %rax
	xorl	%esi, %esi
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movq	48(%rsp), %rsi
	addq	$1, %rsi
	addq	32(%rsp), %rbx
	cmpq	40(%rsp), %rsi
	je	 .L0
.L2:
	movq	%rsi, %rdi
	imulq	%r13, %rdi
	movq	%rdi, 56(%rsp)
	movq	%rsi, 48(%rsp)
	movq	%rsi, %rbp
	imulq	%r15, %rbp
	movq	16(%rsp), %rdx
	xorl	%r14d, %r14d
	jmp	 .L3
	nopl	(%rax,%rax)
.L8:
	imull	%r10d, %r12d
	leaq	(%r14,%rbp), %rdi
	movq	24(%rsp), %rsi
	movl	%r12d, (%rsi,%rdi,4)
	addq	$1, %r14
	addq	$4, %rdx
	cmpq	%r15, %r14
	je	 .L4
.L3:
	xorl	%r11d, %r11d
	cmpl	$1, %r8d
	jne	 .L5
	xorl	%r12d, %r12d
	jmp	 .L6
	nopl	(%rax)
.L5:
	movq	%rdx, %rdi
	xorl	%r12d, %r12d
nopw	%cs:(%rax,%rax)
.L7:
	movl	(%rdi), %r9d
	imull	-4(%rbx,%r11,4), %r9d
	addl	%r12d, %r9d
	movl	(%rdi,%r15,4), %r12d
	imull	(%rbx,%r11,4), %r12d
	addl	%r9d, %r12d
	addq	$2, %r11
	addq	%rax, %rdi
	cmpq	%r11, %rcx
	jne	 .L7
.L6:
	testb	$1, %r13b
	je	 .L8
	movq	56(%rsp), %rdi
	leaq	(%r11,%rdi), %rsi
	movq	%rsi, 64(%rsp)
	imulq	%r15, %r11
	addq	%r14, %r11
	movq	16(%rsp), %rdi
	movq	%rbp, %r9
	movl	(%rdi,%r11,4), %ebp
	movq	8(%rsp), %rdi
	movq	64(%rsp), %rsi
	imull	(%rdi,%rsi,4), %ebp
	addl	%ebp, %r12d
	movq	%r9, %rbp
	jmp	 .L8
.L1:
	movl	%ecx, %ecx
	imulq	%r15, %rcx
	shlq	$2, %rcx
	movq	24(%rsp), %rdi
	xorl	%esi, %esi
	movq	%rcx, %rdx
	callq	 .L0
.L0:
	addq	$72, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq