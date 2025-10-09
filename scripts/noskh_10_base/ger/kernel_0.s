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
	movl	%esi, %r12d
	movl	%edi, %r13d
	leaq	(%r8,%r12,4), %r9
	movl	%r12d, %eax
	andl	$-8, %eax
	movq	%rax, -16(%rsp)
	addq	$-8, %rax
	movq	%rax, -24(%rsp)
	movq	%rax, %rdi
	shrq	$3, %rdi
	addq	$1, %rdi
	movq	%rdi, %rax
	movq	%rdi, -32(%rsp)
	andq	$-2, %rdi
	movq	%rdi, -48(%rsp)
	movq	%r12, %r15
	negq	%r15
	leaq	48(%rdx), %rbx
	leaq	(,%r12,4), %r10
	leaq	4(%rdx), %rbp
	xorl	%r14d, %r14d
	xorps	%xmm0, %xmm0
	movq	%r9, -8(%rsp)
	movq	%r15, -40(%rsp)
	jmp	 .L1
	nopl	(%rax)
.L3:
	addq	$1, %r14
	addq	%r10, %rbx
	addq	%r10, %rbp
	cmpq	%r13, %r14
	je	 .L0
.L1:
	movss	(%rcx,%r14,4), %xmm1
	ucomiss	%xmm0, %xmm1
	jne	 .L2
	jnp	 .L3
.L2:
	movq	%r14, %r11
	imulq	%r12, %r11
	cmpl	$8, %esi
	jb	 .L4
	leaq	(%rdx,%r11,4), %rax
	cmpq	%r9, %rax
	jae	 .L5
	leaq	(%r11,%r12), %rax
	leaq	(%rdx,%rax,4), %rax
	cmpq	%r8, %rax
	jbe	 .L5
.L4:
	xorl	%eax, %eax
.L11:
	movq	%rax, %rdi
	testb	$1, %r12b
	je	 .L6
	addq	%rax, %r11
	movss	(%r8,%rax,4), %xmm2
	mulss	%xmm1, %xmm2
	addss	(%rdx,%r11,4), %xmm2
	movss	%xmm2, (%rdx,%r11,4)
	movq	%rax, %rdi
	orq	$1, %rdi
.L6:
	notq	%rax
	cmpq	%r15, %rax
	je	 .L3
	nopl	(%rax)
.L7:
	movss	(%r8,%rdi,4), %xmm2
	mulss	%xmm1, %xmm2
	addss	-4(%rbp,%rdi,4), %xmm2
	movss	%xmm2, -4(%rbp,%rdi,4)
	movss	4(%r8,%rdi,4), %xmm2
	mulss	%xmm1, %xmm2
	addss	(%rbp,%rdi,4), %xmm2
	movss	%xmm2, (%rbp,%rdi,4)
	addq	$2, %rdi
	cmpq	%rdi, %r12
	jne	 .L7
	jmp	 .L3
.L5:
	movaps	%xmm1, %xmm2
	shufps	$0, %xmm1, %xmm2
	cmpq	$0, -24(%rsp)
	je	 .L8
	movq	-48(%rsp), %r15
	xorl	%r9d, %r9d
nopw	%cs:(%rax,%rax)
.L9:
	movups	(%r8,%r9,4), %xmm3
	movups	16(%r8,%r9,4), %xmm4
	mulps	%xmm2, %xmm3
	movups	-48(%rbx,%r9,4), %xmm5
	addps	%xmm3, %xmm5
	movups	-32(%rbx,%r9,4), %xmm3
	movups	-16(%rbx,%r9,4), %xmm6
	movups	(%rbx,%r9,4), %xmm7
	mulps	%xmm2, %xmm4
	addps	%xmm3, %xmm4
	movups	%xmm5, -48(%rbx,%r9,4)
	movups	%xmm4, -32(%rbx,%r9,4)
	movups	32(%r8,%r9,4), %xmm3
	movups	48(%r8,%r9,4), %xmm4
	mulps	%xmm2, %xmm3
	addps	%xmm6, %xmm3
	mulps	%xmm2, %xmm4
	addps	%xmm7, %xmm4
	movups	%xmm3, -16(%rbx,%r9,4)
	movups	%xmm4, (%rbx,%r9,4)
	addq	$16, %r9
	addq	$-2, %r15
	jne	 .L9
	testb	$1, -32(%rsp)
	je	 .L10
.L12:
	movups	(%r8,%r9,4), %xmm3
	movups	16(%r8,%r9,4), %xmm4
	addq	%r11, %r9
	movups	(%rdx,%r9,4), %xmm5
	movups	16(%rdx,%r9,4), %xmm6
	mulps	%xmm2, %xmm3
	addps	%xmm5, %xmm3
	mulps	%xmm2, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm3, (%rdx,%r9,4)
	movups	%xmm4, 16(%rdx,%r9,4)
.L10:
	movq	-16(%rsp), %rdi
	movq	%rdi, %rax
	cmpq	%r12, %rdi
	movq	-8(%rsp), %r9
	movq	-40(%rsp), %r15
	je	 .L3
	jmp	 .L11
.L8:
	xorl	%r9d, %r9d
	testb	$1, -32(%rsp)
	jne	 .L12
	jmp	 .L10
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq