matinit:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %eax
	movl	%esi, %r8d
	movl	%eax, %r14d
	andl	$-8, %r14d
	leaq	-8(%r14), %rsi
	movq	%rsi, -8(%rsp)
	shrq	$3, %rsi
	addq	$1, %rsi
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%esi, %r9d
	andl	$3, %r9d
	andq	$-4, %rsi
	movq	%rsi, -16(%rsp)
	leaq	112(%rdi), %rbx
	leaq	(,%rax,4), %r15
	leaq	16(%rdi), %r12
	movq	%r9, %r11
	shlq	$5, %r11
	xorl	%r13d, %r13d
	jmp	 .L1
	nopl	(%rax)
.L9:
	addq	$1, %r13
	addq	%r15, %rbx
	addq	%r15, %r12
	addq	%r15, %rdi
	cmpq	%r8, %r13
	je	 .L0
.L1:
	cmpl	$8, %edx
	jae	 .L2
	xorl	%ebp, %ebp
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	cmpq	$24, -8(%rsp)
	jae	 .L4
	xorl	%ebp, %ebp
	jmp	 .L5
	nopl	(%rax)
.L4:
	movq	-16(%rsp), %r10
	xorl	%ebp, %ebp
	nopw	(%rax,%rax)
.L6:
	movdqu	%xmm0, -112(%rbx,%rbp,4)
	movdqu	%xmm0, -96(%rbx,%rbp,4)
	movdqu	%xmm0, -80(%rbx,%rbp,4)
	movdqu	%xmm0, -64(%rbx,%rbp,4)
	movdqu	%xmm0, -48(%rbx,%rbp,4)
	movdqu	%xmm0, -32(%rbx,%rbp,4)
	movdqu	%xmm0, -16(%rbx,%rbp,4)
	movdqu	%xmm0, (%rbx,%rbp,4)
	addq	$32, %rbp
	addq	$-4, %r10
	jne	 .L6
.L5:
	testq	%r9, %r9
	je	 .L7
	leaq	(%r12,%rbp,4), %rbp
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movdqu	%xmm0, -16(%rbp,%rsi)
	movdqu	%xmm0, (%rbp,%rsi)
	addq	$32, %rsi
	cmpq	%rsi, %r11
	jne	 .L8
.L7:
	movq	%r14, %rbp
	cmpq	%rax, %r14
	je	 .L9
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L3:
	movl	%ecx, (%rdi,%rbp,4)
	addq	$1, %rbp
	cmpq	%rbp, %rax
	jne	 .L3
	jmp	 .L9
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq