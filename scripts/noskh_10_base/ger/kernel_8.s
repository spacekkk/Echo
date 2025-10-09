ger:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	movq	%r8, %r14
	movl	%esi, %r13d
	movl	%edi, %r8d
	leaq	(%rcx,%r13,4), %rax
	movq	%rax, -16(%rsp)
	movl	%r13d, %eax
	andl	$-8, %eax
	movq	%rax, -24(%rsp)
	movq	%r13, %rax
	negq	%rax
	movq	%rax, -8(%rsp)
	leaq	16(%r14), %rbx
	leaq	(,%r13,4), %r15
	movq	%r15, %r12
	andq	$-32, %r12
	leaq	4(%r14), %rdi
	xorl	%eax, %eax
	movq	%r8, -32(%rsp)
	movq	%r15, -40(%rsp)
	jmp	 .L1
	nopw	(%rax,%rax)
.L4:
	addq	$1, %rax
	addq	%r15, %rbx
	addq	%r15, %rdi
	cmpq	%r8, %rax
	je	 .L0
.L1:
	movq	%rax, %r11
	imulq	%r13, %r11
	cmpl	$8, %esi
	jae	 .L2
	xorl	%r10d, %r10d
.L7:
	movq	%r10, %r9
	testb	$1, %r13b
	je	 .L3
	movss	(%rdx,%rax,4), %xmm0
	addq	%r10, %r11
	mulss	(%rcx,%r10,4), %xmm0
	addss	(%r14,%r11,4), %xmm0
	movss	%xmm0, (%r14,%r11,4)
	movq	%r10, %r9
	orq	$1, %r9
.L3:
	notq	%r10
	cmpq	-8(%rsp), %r10
	je	 .L4
	nopw	(%rax,%rax)
.L5:
	movss	(%rdx,%rax,4), %xmm0
	mulss	(%rcx,%r9,4), %xmm0
	addss	-4(%rdi,%r9,4), %xmm0
	movss	%xmm0, -4(%rdi,%r9,4)
	movss	(%rdx,%rax,4), %xmm0
	mulss	4(%rcx,%r9,4), %xmm0
	addss	(%rdi,%r9,4), %xmm0
	movss	%xmm0, (%rdi,%r9,4)
	addq	$2, %r9
	cmpq	%r9, %r13
	jne	 .L5
	jmp	 .L4
	nop
.L2:
	leaq	(%r11,%r13), %r9
	leaq	(%r14,%r11,4), %rbp
	movq	%r14, %r8
	leaq	(%r14,%r9,4), %r10
	leaq	(%rdx,%rax,4), %r9
	addq	$4, %r9
	leaq	(%rdx,%rax,4), %r14
	cmpq	%r9, %rbp
	setb	%r15b
	cmpq	%r10, %r14
	setb	%r14b
	cmpq	-16(%rsp), %rbp
	setb	%r9b
	cmpq	%rcx, %r10
	seta	%bpl
	testb	%r14b, %r15b
	jne	 .L6
	movl	$0, %r10d
	andb	%bpl, %r9b
	movq	%r8, %r14
	movq	-32(%rsp), %r8
	movq	-40(%rsp), %r15
	jne	 .L7
	movss	(%rdx,%rax,4), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%ebp, %ebp
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movups	(%rcx,%rbp), %xmm1
	movups	16(%rcx,%rbp), %xmm2
	movups	-16(%rbx,%rbp), %xmm3
	movups	(%rbx,%rbp), %xmm4
	mulps	%xmm0, %xmm1
	addps	%xmm3, %xmm1
	mulps	%xmm0, %xmm2
	addps	%xmm4, %xmm2
	movups	%xmm1, -16(%rbx,%rbp)
	movups	%xmm2, (%rbx,%rbp)
	addq	$32, %rbp
	cmpq	%rbp, %r12
	jne	 .L8
	movq	-24(%rsp), %rbp
	movq	%rbp, %r10
	cmpq	%r13, %rbp
	je	 .L4
	jmp	 .L7
.L6:
	xorl	%r10d, %r10d
	movq	%r8, %r14
	movq	-32(%rsp), %r8
	movq	-40(%rsp), %r15
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq