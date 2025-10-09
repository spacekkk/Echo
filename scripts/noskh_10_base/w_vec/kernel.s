w_vec:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	cmpl	$8, %ecx
	jae	 .L1
	xorl	%ecx, %ecx
.L4:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r8b
	je	 .L2
	movss	(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi,%rcx,4), %xmm1
	movss	%xmm1, (%rdx,%rcx,4)
	orq	$1, %rcx
.L2:
	addq	%r8, %rax
	je	 .L0
	nop
.L3:
	movss	(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi,%rcx,4), %xmm1
	movss	%xmm1, (%rdx,%rcx,4)
	movss	4(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rsi,%rcx,4), %xmm1
	movss	%xmm1, 4(%rdx,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r8
	jne	 .L3
	jmp	 .L0
.L1:
	leaq	(%rdx,%r8,4), %rcx
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rdx, %rax
	seta	%r10b
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rcx
	seta	%r11b
	cmpq	%rdx, %rax
	seta	%al
	cmpq	%rsi, %rcx
	seta	%r9b
	xorl	%ecx, %ecx
	testb	%r11b, %r10b
	jne	 .L4
	andb	%r9b, %al
	jne	 .L4
	movl	%r8d, %ecx
	andl	$-8, %ecx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-8(%rcx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L5
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%eax, %eax
.L6:
	movups	(%rdi,%rax,4), %xmm2
	movups	16(%rdi,%rax,4), %xmm3
	movups	(%rsi,%rax,4), %xmm4
	movups	16(%rsi,%rax,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%rdx,%rax,4)
	movups	%xmm3, 16(%rdx,%rax,4)
	movups	32(%rdi,%rax,4), %xmm2
	movups	48(%rdi,%rax,4), %xmm3
	movups	32(%rsi,%rax,4), %xmm4
	movups	48(%rsi,%rax,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, 32(%rdx,%rax,4)
	movups	%xmm3, 48(%rdx,%rax,4)
	addq	$16, %rax
	addq	$-2, %r10
	jne	 .L6
	testb	$1, %r9b
	je	 .L7
.L8:
	movups	(%rdi,%rax,4), %xmm2
	movups	16(%rdi,%rax,4), %xmm3
	movups	(%rsi,%rax,4), %xmm4
	movups	16(%rsi,%rax,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%rdx,%rax,4)
	movups	%xmm3, 16(%rdx,%rax,4)
.L7:
	cmpq	%r8, %rcx
	jne	 .L4
.L0:
	retq
.L5:
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L8
	jmp	 .L7