matsub:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movl	%r8d, -92(%rsp)
	movq	%rsi, -80(%rsp)
	movq	%rdi, -88(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$0, -92(%rsp)
	jle	 .L0
	movq	%rdx, %rdi
	movl	-92(%rsp), %r8d
	movl	%ecx, %eax
	movq	%rax, -8(%rsp)
	movl	%r8d, %eax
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
	movq	%r8, %rax
	negq	%rax
	movq	%rax, -32(%rsp)
	leaq	48(%rdx), %rcx
	leaq	(,%r8,4), %rax
	movq	%rax, -16(%rsp)
	movq	-80(%rsp), %rax
	leaq	48(%rax), %rbx
	movq	-88(%rsp), %rdx
	leaq	48(%rdx), %rbp
	leaq	4(%rdx), %r14
	leaq	4(%rax), %r10
	leaq	4(%rdi), %r11
	xorl	%r15d, %r15d
	movq	%rdi, -72(%rsp)
	jmp	 .L1
	nop
.L4:
	addq	$1, %r15
	movq	-16(%rsp), %rax
	addq	%rax, %rcx
	addq	%rax, %rbx
	addq	%rax, %rbp
	addq	%rax, %r14
	addq	%rax, %r10
	addq	%rax, %r11
	cmpq	-8(%rsp), %r15
	je	 .L0
.L1:
	movq	%r15, %r9
	imulq	%r8, %r9
	cmpl	$8, -92(%rsp)
	jae	 .L2
	xorl	%edx, %edx
.L7:
	movq	%rdx, %rax
	testb	$1, %r8b
	je	 .L3
	addq	%rdx, %r9
	movq	-88(%rsp), %rax
	movl	(%rax,%r9,4), %eax
	movq	-80(%rsp), %rsi
	subl	(%rsi,%r9,4), %eax
	movl	%eax, (%rdi,%r9,4)
	movq	%rdx, %rax
	orq	$1, %rax
.L3:
	notq	%rdx
	cmpq	-32(%rsp), %rdx
	je	 .L4
	nopl	(%rax)
.L5:
	movl	-4(%r14,%rax,4), %edx
	subl	-4(%r10,%rax,4), %edx
	movl	%edx, -4(%r11,%rax,4)
	movl	(%r14,%rax,4), %edx
	subl	(%r10,%rax,4), %edx
	movl	%edx, (%r11,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %r8
	jne	 .L5
	jmp	 .L4
	nopl	(%rax)
.L2:
	leaq	(%r9,%r8), %rax
	leaq	(%rdi,%r9,4), %rdx
	leaq	(%rdi,%rax,4), %rsi
	movq	-80(%rsp), %rdi
	leaq	(%rdi,%rax,4), %r13
	leaq	(%rdi,%r9,4), %rdi
	movq	%rdi, -24(%rsp)
	movq	-88(%rsp), %rdi
	leaq	(%rdi,%rax,4), %rax
	leaq	(%rdi,%r9,4), %rdi
	cmpq	%rax, %rdx
	setb	%r12b
	cmpq	%rsi, %rdi
	setb	%dil
	cmpq	%r13, %rdx
	setb	%al
	cmpq	%rsi, -24(%rsp)
	setb	%sil
	testb	%dil, %r12b
	jne	 .L6
	movl	$0, %edx
	andb	%sil, %al
	movq	-72(%rsp), %rdi
	jne	 .L7
	cmpq	$0, -48(%rsp)
	je	 .L8
	movq	-64(%rsp), %r13
	xorl	%r12d, %r12d
	nopl	(%rax,%rax)
.L9:
	movdqu	-48(%rbp,%r12,4), %xmm0
	movdqu	-32(%rbp,%r12,4), %xmm1
	movdqu	-48(%rbx,%r12,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	-32(%rbx,%r12,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, -48(%rcx,%r12,4)
	movdqu	%xmm1, -32(%rcx,%r12,4)
	movdqu	-16(%rbp,%r12,4), %xmm0
	movdqu	(%rbp,%r12,4), %xmm1
	movdqu	-16(%rbx,%r12,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	(%rbx,%r12,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, -16(%rcx,%r12,4)
	movdqu	%xmm1, (%rcx,%r12,4)
	addq	$16, %r12
	addq	$-2, %r13
	jne	 .L9
	testb	$1, -56(%rsp)
	je	 .L10
.L11:
	addq	%r9, %r12
	movq	-88(%rsp), %rax
	movdqu	(%rax,%r12,4), %xmm0
	movdqu	16(%rax,%r12,4), %xmm1
	movq	-80(%rsp), %rax
	movdqu	(%rax,%r12,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rax,%r12,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdi,%r12,4)
	movdqu	%xmm1, 16(%rdi,%r12,4)
.L10:
	movq	-40(%rsp), %rax
	movq	%rax, %rdx
	cmpq	%r8, %rax
	je	 .L4
	jmp	 .L7
.L6:
	xorl	%edx, %edx
	movq	-72(%rsp), %rdi
	jmp	 .L7
.L8:
	xorl	%r12d, %r12d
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