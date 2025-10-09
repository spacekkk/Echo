matmul_sca:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r8d, %r8d
	jle	 .L0
	cvtsi2ss	%r9d, %xmm0
	movl	%ecx, %r9d
	movl	%r8d, %r14d
	movl	%r9d, %eax
	andl	$-8, %eax
	movq	%rax, -8(%rsp)
	addq	$-8, %rax
	movq	%rax, -16(%rsp)
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movq	%rdx, %rax
	movq	%rdx, -24(%rsp)
	andq	$-2, %rdx
	movq	%rdx, -32(%rsp)
	movl	%r9d, %r11d
	andl	$3, %r11d
	leaq	48(%rdi), %rdx
	leaq	(,%r9,4), %r12
	leaq	48(%rsi), %rbx
	xorl	%r13d, %r13d
	movq	%rsi, %rbp
	movq	%rdi, %r15
	movq	%r11, -40(%rsp)
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nop
.L8:
	addq	$1, %r13
	addq	%r12, %rdx
	addq	%r12, %rbx
	addq	%r12, %r15
	addq	%r12, %rbp
	cmpq	%r14, %r13
	je	 .L0
.L1:
	cmpl	$8, %ecx
	jae	 .L2
	xorl	%r8d, %r8d
	jmp	 .L3
nopw	%cs:(%rax,%rax)
.L2:
	movq	%r14, %r11
	movq	%r13, %r8
	imulq	%r9, %r8
	leaq	(%r8,%r9), %rax
	leaq	(%rsi,%rax,4), %r10
	leaq	(%rdi,%r8,4), %r14
	cmpq	%r10, %r14
	jae	 .L4
	leaq	(%rsi,%r8,4), %r10
	leaq	(%rdi,%rax,4), %rax
	cmpq	%rax, %r10
	jae	 .L4
	xorl	%r8d, %r8d
	movq	%r11, %r14
	movq	-40(%rsp), %r11
	jmp	 .L3
	nopl	(%rax,%rax)
.L4:
	cmpq	$0, -16(%rsp)
	movq	%r11, %r14
	je	 .L5
	movq	-32(%rsp), %rax
	xorl	%r10d, %r10d
	movq	-40(%rsp), %r11
	nopl	(%rax)
.L6:
	movups	-48(%rbx,%r10,4), %xmm2
	movups	-32(%rbx,%r10,4), %xmm3
	mulps	%xmm1, %xmm2
	mulps	%xmm1, %xmm3
	movups	%xmm2, -48(%rdx,%r10,4)
	movups	%xmm3, -32(%rdx,%r10,4)
	movups	-16(%rbx,%r10,4), %xmm2
	movups	(%rbx,%r10,4), %xmm3
	mulps	%xmm1, %xmm2
	mulps	%xmm1, %xmm3
	movups	%xmm2, -16(%rdx,%r10,4)
	movups	%xmm3, (%rdx,%r10,4)
	addq	$16, %r10
	addq	$-2, %rax
	jne	 .L6
	testb	$1, -24(%rsp)
	je	 .L7
.L12:
	addq	%r8, %r10
	movups	(%rsi,%r10,4), %xmm2
	movups	16(%rsi,%r10,4), %xmm3
	mulps	%xmm1, %xmm2
	mulps	%xmm1, %xmm3
	movups	%xmm2, (%rdi,%r10,4)
	movups	%xmm3, 16(%rdi,%r10,4)
.L7:
	movq	-8(%rsp), %rax
	movq	%rax, %r8
	cmpq	%r9, %rax
	je	 .L8
	nopl	(%rax,%rax)
.L3:
	movq	%r8, %r10
	notq	%r10
	addq	%r9, %r10
	testq	%r11, %r11
	je	 .L9
	movq	%r11, %rax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L10:
	movss	(%rbp,%r8,4), %xmm2
	mulss	%xmm0, %xmm2
	movss	%xmm2, (%r15,%r8,4)
	addq	$1, %r8
	addq	$-1, %rax
	jne	 .L10
.L9:
	cmpq	$3, %r10
	jb	 .L8
nopw	%cs:(%rax,%rax)
	nop
.L11:
	movss	(%rbp,%r8,4), %xmm2
	mulss	%xmm0, %xmm2
	movss	%xmm2, (%r15,%r8,4)
	movss	4(%rbp,%r8,4), %xmm2
	mulss	%xmm0, %xmm2
	movss	%xmm2, 4(%r15,%r8,4)
	movss	8(%rbp,%r8,4), %xmm2
	mulss	%xmm0, %xmm2
	movss	%xmm2, 8(%r15,%r8,4)
	movss	12(%rbp,%r8,4), %xmm2
	mulss	%xmm0, %xmm2
	movss	%xmm2, 12(%r15,%r8,4)
	addq	$4, %r8
	cmpq	%r8, %r9
	jne	 .L11
	jmp	 .L8
.L5:
	xorl	%r10d, %r10d
	movq	-40(%rsp), %r11
	testb	$1, -24(%rsp)
	jne	 .L12
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq