matmul_sca:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, -88(%rsp)
	movq	%rdi, -96(%rsp)
	testl	%r8d, %r8d
	jle	 .L0
	testl	%r9d, %r9d
	jle	 .L0
	movl	%r9d, %r12d
	movl	%r8d, %eax
	movq	%rax, -8(%rsp)
	movl	%r12d, %eax
	andl	$-8, %eax
	movq	%rax, -40(%rsp)
	addq	$-8, %rax
	movq	%rax, -48(%rsp)
	movq	%rax, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rsi, %rax
	movq	%rsi, -56(%rsp)
	andq	$-2, %rsi
	movq	%rsi, -64(%rsp)
	movq	%r12, %rax
	negq	%rax
	movq	%rax, -32(%rsp)
	movq	-96(%rsp), %rsi
	leaq	48(%rsi), %rbx
	leaq	(,%r12,4), %rax
	movq	%rax, -16(%rsp)
	leaq	48(%rdx), %rbp
	movq	-88(%rsp), %rax
	leaq	48(%rax), %r14
	leaq	4(%rax), %r11
	leaq	4(%rdx), %r15
	leaq	4(%rsi), %r10
	xorl	%r13d, %r13d
	pshufd	$245, %xmm0, %xmm1
	movl	%r9d, -100(%rsp)
	movq	%rdx, -72(%rsp)
	jmp	 .L1
	nopl	(%rax,%rax)
.L4:
	addq	$1, %r13
	movq	-16(%rsp), %rax
	addq	%rax, %rbx
	addq	%rax, %rbp
	addq	%rax, %r14
	addq	%rax, %r11
	addq	%rax, %r15
	addq	%rax, %r10
	cmpq	-8(%rsp), %r13
	je	 .L0
.L1:
	movq	%r13, %r8
	imulq	%r12, %r8
	cmpl	$8, %r9d
	jae	 .L2
	xorl	%esi, %esi
.L7:
	movq	%rsi, %rdi
	testb	$1, %r12b
	je	 .L3
	addq	%rsi, %r8
	movq	-88(%rsp), %rax
	movl	(%rax,%r8,4), %eax
	imull	%ecx, %eax
	addl	(%rdx,%r8,4), %eax
	movq	-96(%rsp), %rdi
	movl	%eax, (%rdi,%r8,4)
	movq	%rsi, %rdi
	orq	$1, %rdi
.L3:
	notq	%rsi
	cmpq	-32(%rsp), %rsi
	je	 .L4
	nopl	(%rax,%rax)
.L5:
	movl	-4(%r11,%rdi,4), %esi
	imull	%ecx, %esi
	addl	-4(%r15,%rdi,4), %esi
	movl	%esi, -4(%r10,%rdi,4)
	movl	(%r11,%rdi,4), %esi
	imull	%ecx, %esi
	addl	(%r15,%rdi,4), %esi
	movl	%esi, (%r10,%rdi,4)
	addq	$2, %rdi
	cmpq	%rdi, %r12
	jne	 .L5
	jmp	 .L4
	nop
.L2:
	movq	%r13, -80(%rsp)
	leaq	(%r8,%r12), %rax
	movq	-96(%rsp), %rdi
	leaq	(%rdi,%r8,4), %rsi
	leaq	(%rdi,%rax,4), %rdi
	leaq	(%rdx,%rax,4), %r9
	leaq	(%rdx,%r8,4), %rdx
	movq	%rdx, -24(%rsp)
	movq	-88(%rsp), %rdx
	leaq	(%rdx,%rax,4), %rax
	leaq	(%rdx,%r8,4), %rdx
	cmpq	%rax, %rsi
	setb	%r13b
	cmpq	%rdi, %rdx
	setb	%al
	cmpq	%r9, %rsi
	setb	%dl
	cmpq	%rdi, -24(%rsp)
	setb	%r9b
	testb	%al, %r13b
	jne	 .L6
	movl	$0, %esi
	andb	%r9b, %dl
	movl	-100(%rsp), %r9d
	movq	-72(%rsp), %rdx
	movq	-80(%rsp), %r13
	jne	 .L7
	cmpq	$0, -48(%rsp)
	je	 .L8
	movq	-64(%rsp), %rsi
	xorl	%r13d, %r13d
nopw	%cs:(%rax,%rax)
.L9:
	movdqu	-48(%r14,%r13,4), %xmm2
	movdqu	-32(%r14,%r13,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	-48(%rbp,%r13,4), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	-32(%rbp,%r13,4), %xmm2
	paddd	%xmm3, %xmm2
	movdqu	%xmm4, -48(%rbx,%r13,4)
	movdqu	%xmm2, -32(%rbx,%r13,4)
	movdqu	-16(%r14,%r13,4), %xmm2
	movdqu	(%r14,%r13,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	-16(%rbp,%r13,4), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	(%rbp,%r13,4), %xmm2
	paddd	%xmm3, %xmm2
	movdqu	%xmm4, -16(%rbx,%r13,4)
	movdqu	%xmm2, (%rbx,%r13,4)
	addq	$16, %r13
	addq	$-2, %rsi
	jne	 .L9
	testb	$1, -56(%rsp)
	je	 .L10
.L11:
	addq	%r8, %r13
	movq	-88(%rsp), %rax
	movdqu	(%rax,%r13,4), %xmm2
	movdqu	16(%rax,%r13,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	(%rdx,%r13,4), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	16(%rdx,%r13,4), %xmm2
	paddd	%xmm3, %xmm2
	movq	-96(%rsp), %rax
	movdqu	%xmm4, (%rax,%r13,4)
	movdqu	%xmm2, 16(%rax,%r13,4)
.L10:
	movq	-40(%rsp), %rax
	movq	%rax, %rsi
	cmpq	%r12, %rax
	movq	-80(%rsp), %r13
	je	 .L4
	jmp	 .L7
.L6:
	xorl	%esi, %esi
	movl	-100(%rsp), %r9d
	movq	-72(%rsp), %rdx
	movq	-80(%rsp), %r13
	jmp	 .L7
.L8:
	xorl	%r13d, %r13d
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