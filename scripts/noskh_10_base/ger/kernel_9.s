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
	movl	%esi, %r13d
	movl	%edi, %r9d
	leaq	(%rcx,%r13,4), %r15
	movl	%r13d, %eax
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
	movq	%r13, %r12
	negq	%r12
	leaq	48(%r8), %rdi
	leaq	(,%r13,4), %r10
	leaq	4(%r8), %rbp
	xorl	%r14d, %r14d
	movq	%r15, -8(%rsp)
	movq	%r12, -40(%rsp)
	jmp	 .L1
	nopl	(%rax)
.L5:
	addq	$1, %r14
	addq	%r10, %rdi
	addq	%r10, %rbp
	cmpq	%r9, %r14
	je	 .L0
.L1:
	movq	%r14, %r11
	imulq	%r13, %r11
	movss	(%rdx,%r14,4), %xmm0
	cmpl	$8, %esi
	jb	 .L2
	leaq	(%r8,%r11,4), %rax
	cmpq	%r15, %rax
	jae	 .L3
	leaq	(%r11,%r13), %rax
	leaq	(%r8,%rax,4), %rax
	cmpq	%rcx, %rax
	jbe	 .L3
.L2:
	xorl	%eax, %eax
.L10:
	movq	%rax, %rbx
	testb	$1, %r13b
	je	 .L4
	addq	%rax, %r11
	movss	(%rcx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%r8,%r11,4), %xmm1
	movss	%xmm1, (%r8,%r11,4)
	movq	%rax, %rbx
	orq	$1, %rbx
.L4:
	notq	%rax
	cmpq	%r12, %rax
	je	 .L5
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movss	(%rcx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	-4(%rbp,%rbx,4), %xmm1
	movss	%xmm1, -4(%rbp,%rbx,4)
	movss	4(%rcx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rbp,%rbx,4), %xmm1
	movss	%xmm1, (%rbp,%rbx,4)
	addq	$2, %rbx
	cmpq	%rbx, %r13
	jne	 .L6
	jmp	 .L5
	nopl	(%rax)
.L3:
	movq	%r9, %r12
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	cmpq	$0, -24(%rsp)
	je	 .L7
	movq	-48(%rsp), %r9
	xorl	%r15d, %r15d
	nop
.L8:
	movups	(%rcx,%r15,4), %xmm2
	movups	16(%rcx,%r15,4), %xmm3
	mulps	%xmm1, %xmm2
	movups	-48(%rdi,%r15,4), %xmm4
	addps	%xmm2, %xmm4
	movups	-32(%rdi,%r15,4), %xmm2
	movups	-16(%rdi,%r15,4), %xmm5
	movups	(%rdi,%r15,4), %xmm6
	mulps	%xmm1, %xmm3
	addps	%xmm2, %xmm3
	movups	%xmm4, -48(%rdi,%r15,4)
	movups	%xmm3, -32(%rdi,%r15,4)
	movups	32(%rcx,%r15,4), %xmm2
	movups	48(%rcx,%r15,4), %xmm3
	mulps	%xmm1, %xmm2
	addps	%xmm5, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm6, %xmm3
	movups	%xmm2, -16(%rdi,%r15,4)
	movups	%xmm3, (%rdi,%r15,4)
	addq	$16, %r15
	addq	$-2, %r9
	jne	 .L8
	testb	$1, -32(%rsp)
	je	 .L9
.L11:
	movups	(%rcx,%r15,4), %xmm2
	movups	16(%rcx,%r15,4), %xmm3
	addq	%r11, %r15
	movups	(%r8,%r15,4), %xmm4
	movups	16(%r8,%r15,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%r8,%r15,4)
	movups	%xmm3, 16(%r8,%r15,4)
.L9:
	movq	-16(%rsp), %rbx
	movq	%rbx, %rax
	cmpq	%r13, %rbx
	movq	%r12, %r9
	movq	-8(%rsp), %r15
	movq	-40(%rsp), %r12
	je	 .L5
	jmp	 .L10
.L7:
	xorl	%r15d, %r15d
	testb	$1, -32(%rsp)
	jne	 .L11
	jmp	 .L9
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq