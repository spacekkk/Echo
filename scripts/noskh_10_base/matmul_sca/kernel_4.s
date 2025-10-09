matmul_sca:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$56, %rsp
	movq	%rdx, 16(%rsp)
	movq	%rsi, 8(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r9d, %r9d
	jle	 .L0
	movl	%r9d, %r15d
	testl	%r8d, %r8d
	jle	 .L1
	movl	112(%rsp), %ebp
	movl	%r8d, %r10d
	movl	%ecx, %eax
	movq	%rax, 32(%rsp)
	movl	%r10d, %ecx
	andl	$-2, %ecx
	movq	8(%rsp), %rax
	leaq	4(%rax), %rbx
	leaq	(,%r10,4), %rax
	movq	%rax, 24(%rsp)
	leaq	(,%r15,8), %rax
	xorl	%r13d, %r13d
	jmp	 .L2
	nopl	(%rax)
.L4:
	movq	40(%rsp), %r13
	addq	$1, %r13
	addq	24(%rsp), %rbx
	cmpq	32(%rsp), %r13
	je	 .L0
.L2:
	movq	%r13, %rdx
	imulq	%r10, %rdx
	movq	%rdx, 48(%rsp)
	movq	%r13, 40(%rsp)
	imulq	%r15, %r13
	movq	16(%rsp), %r9
	xorl	%r14d, %r14d
	jmp	 .L3
	nopl	(%rax,%rax)
.L8:
	imull	%ebp, %r12d
	leaq	(%r14,%r13), %rdx
	movl	%r12d, (%rdi,%rdx,4)
	addq	$1, %r14
	addq	$4, %r9
	cmpq	%r15, %r14
	je	 .L4
.L3:
	xorl	%r11d, %r11d
	cmpl	$1, %r8d
	jne	 .L5
	xorl	%r12d, %r12d
	jmp	 .L6
	nopw	(%rax,%rax)
.L5:
	movq	%r9, %rdx
	xorl	%r12d, %r12d
nopw	%cs:(%rax,%rax)
.L7:
	movl	(%rdx), %esi
	imull	-4(%rbx,%r11,4), %esi
	addl	%r12d, %esi
	movl	(%rdx,%r15,4), %r12d
	imull	(%rbx,%r11,4), %r12d
	addl	%esi, %r12d
	addq	$2, %r11
	addq	%rax, %rdx
	cmpq	%r11, %rcx
	jne	 .L7
.L6:
	testb	$1, %r10b
	je	 .L8
	movq	48(%rsp), %rdx
	addq	%r11, %rdx
	imulq	%r15, %r11
	addq	%r14, %r11
	movq	16(%rsp), %rsi
	movl	(%rsi,%r11,4), %esi
	movl	%ebp, %r11d
	movq	8(%rsp), %rbp
	imull	(%rbp,%rdx,4), %esi
	movl	%r11d, %ebp
	addl	%esi, %r12d
	jmp	 .L8
.L1:
	movl	%ecx, %edx
	imulq	%r15, %rdx
	shlq	$2, %rdx
	xorl	%esi, %esi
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