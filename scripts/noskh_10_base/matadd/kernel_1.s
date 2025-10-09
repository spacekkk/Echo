matadd:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, -80(%rsp)
	movq	%rdi, -88(%rsp)
	movl	%ecx, -92(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r8d, %r8d
	jle	 .L0
	movq	%rdx, %rdi
	movl	-92(%rsp), %r13d
	movl	%r8d, %eax
	movq	%rax, -8(%rsp)
	movl	%r13d, %eax
	andl	$-8, %eax
	movq	%rax, -40(%rsp)
	addq	$-8, %rax
	movq	%rax, -48(%rsp)
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	movq	%rcx, %rax
	movq	%rcx, -56(%rsp)
	andq	$-2, %rcx
	movq	%rcx, -64(%rsp)
	movq	%r13, %rax
	negq	%rax
	movq	%rax, -32(%rsp)
	movq	-88(%rsp), %rdx
	leaq	48(%rdx), %rbx
	leaq	(,%r13,4), %rax
	movq	%rax, -16(%rsp)
	leaq	48(%rdi), %rax
	movq	-80(%rsp), %rcx
	leaq	48(%rcx), %rbp
	leaq	4(%rcx), %r14
	leaq	4(%rdi), %r10
	leaq	4(%rdx), %r11
	xorl	%r8d, %r8d
	movq	%rdi, -72(%rsp)
	jmp	 .L1
	nopl	(%rax)
.L4:
	addq	$1, %r8
	movq	-16(%rsp), %rcx
	addq	%rcx, %rbx
	addq	%rcx, %rax
	addq	%rcx, %rbp
	addq	%rcx, %r14
	addq	%rcx, %r10
	addq	%rcx, %r11
	cmpq	-8(%rsp), %r8
	je	 .L0
.L1:
	movq	%r8, %r9
	imulq	%r13, %r9
	cmpl	$8, -92(%rsp)
	jae	 .L2
	xorl	%edx, %edx
.L7:
	movq	%rdx, %rcx
	testb	$1, %r13b
	je	 .L3
	addq	%rdx, %r9
	movl	(%rdi,%r9,4), %ecx
	movq	-80(%rsp), %rsi
	addl	(%rsi,%r9,4), %ecx
	movq	-88(%rsp), %rsi
	movl	%ecx, (%rsi,%r9,4)
	movq	%rdx, %rcx
	orq	$1, %rcx
.L3:
	notq	%rdx
	cmpq	-32(%rsp), %rdx
	je	 .L4
	nopl	(%rax)
.L5:
	movl	-4(%r10,%rcx,4), %edx
	addl	-4(%r14,%rcx,4), %edx
	movl	%edx, -4(%r11,%rcx,4)
	movl	(%r10,%rcx,4), %edx
	addl	(%r14,%rcx,4), %edx
	movl	%edx, (%r11,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r13
	jne	 .L5
	jmp	 .L4
	nopl	(%rax)
.L2:
	leaq	(%r9,%r13), %rcx
	movq	-88(%rsp), %rsi
	leaq	(%rsi,%r9,4), %rdx
	leaq	(%rsi,%rcx,4), %rsi
	leaq	(%rdi,%rcx,4), %r12
	leaq	(%rdi,%r9,4), %rdi
	movq	%rdi, -24(%rsp)
	movq	-80(%rsp), %rdi
	leaq	(%rdi,%rcx,4), %rcx
	leaq	(%rdi,%r9,4), %rdi
	cmpq	%rcx, %rdx
	setb	%r15b
	cmpq	%rsi, %rdi
	setb	%dil
	cmpq	%r12, %rdx
	setb	%cl
	cmpq	%rsi, -24(%rsp)
	setb	%sil
	testb	%dil, %r15b
	jne	 .L6
	movl	$0, %edx
	andb	%sil, %cl
	movq	-72(%rsp), %rdi
	jne	 .L7
	cmpq	$0, -48(%rsp)
	je	 .L8
	movq	-64(%rsp), %r12
	xorl	%r15d, %r15d
	nopl	(%rax,%rax)
.L9:
	movdqu	-48(%rbp,%r15,4), %xmm0
	movdqu	-32(%rbp,%r15,4), %xmm1
	movdqu	-48(%rax,%r15,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-32(%rax,%r15,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, -48(%rbx,%r15,4)
	movdqu	%xmm0, -32(%rbx,%r15,4)
	movdqu	-16(%rbp,%r15,4), %xmm0
	movdqu	(%rbp,%r15,4), %xmm1
	movdqu	-16(%rax,%r15,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	(%rax,%r15,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, -16(%rbx,%r15,4)
	movdqu	%xmm0, (%rbx,%r15,4)
	addq	$16, %r15
	addq	$-2, %r12
	jne	 .L9
	testb	$1, -56(%rsp)
	je	 .L10
.L11:
	addq	%r9, %r15
	movq	-80(%rsp), %rcx
	movdqu	(%rcx,%r15,4), %xmm0
	movdqu	16(%rcx,%r15,4), %xmm1
	movdqu	(%rdi,%r15,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%r15,4), %xmm0
	paddd	%xmm1, %xmm0
	movq	-88(%rsp), %rcx
	movdqu	%xmm2, (%rcx,%r15,4)
	movdqu	%xmm0, 16(%rcx,%r15,4)
.L10:
	movq	-40(%rsp), %rcx
	movq	%rcx, %rdx
	cmpq	%r13, %rcx
	je	 .L4
	jmp	 .L7
.L6:
	xorl	%edx, %edx
	movq	-72(%rsp), %rdi
	jmp	 .L7
.L8:
	xorl	%r15d, %r15d
	testb	$1, -56(%rsp)
	jne	 .L11
	jmp	 .L10
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq