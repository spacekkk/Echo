convol:
	.cfi_startproc
	pushq	%rbx
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	cmpl	$1, %esi
	jne	 .L1
	movl	%edi, %r10d
	cmpl	$8, %edi
	jae	 .L2
	xorl	%esi, %esi
.L12:
	movq	%rsi, %rax
	notq	%rax
	testb	$1, %r10b
	je	 .L3
	movss	(%rdx,%rsi,4), %xmm0
	mulss	(%rcx), %xmm0
	xorps	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%r8,%rsi,4)
	orq	$1, %rsi
.L3:
	addq	%r10, %rax
	je	 .L0
	xorps	%xmm0, %xmm0
	nopw	(%rax,%rax)
.L4:
	movss	(%rdx,%rsi,4), %xmm1
	mulss	(%rcx), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%r8,%rsi,4)
	movss	4(%rdx,%rsi,4), %xmm1
	mulss	(%rcx), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, 4(%r8,%rsi,4)
	addq	$2, %rsi
	cmpq	%rsi, %r10
	jne	 .L4
	jmp	 .L0
.L1:
	andl	$-2, %esi
	movl	%edi, %r9d
	testq	%rsi, %rsi
	je	 .L5
	xorl	%r11d, %r11d
	jmp	 .L6
	nopw	(%rax,%rax)
.L11:
	movss	%xmm0, (%r8,%r11,4)
	addq	$1, %r11
	cmpq	%r9, %r11
	je	 .L0
.L6:
	movq	%r9, %r10
	subq	%r11, %r10
	xorps	%xmm0, %xmm0
	movq	%r11, %rdi
	xorl	%eax, %eax
	jmp	 .L7
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L9:
	addq	$2, %rax
	addq	$-2, %rdi
	cmpq	%rsi, %rax
	jae	 .L8
.L7:
	testq	%rdi, %rdi
	js	 .L9
	movl	%edi, %ebx
	movss	(%rdx,%rbx,4), %xmm1
	mulss	(%rcx,%rax,4), %xmm1
	addss	%xmm0, %xmm1
	movss	-4(%rdx,%rdi,4), %xmm0
	mulss	4(%rcx,%rax,4), %xmm0
	addss	%xmm1, %xmm0
	jmp	 .L9
nopw	%cs:(%rax,%rax)
	nop
.L8:
	testl	%edi, %edi
	js	 .L10
	cmpq	$2, %r10
	jl	 .L10
	movl	%edi, %edi
	movss	(%rdx,%rdi,4), %xmm1
	mulss	(%rcx,%rax,4), %xmm1
	addss	%xmm1, %xmm0
.L10:
	movq	%r11, %rax
	subq	%rsi, %rax
	js	 .L11
	movl	%eax, %eax
	movss	(%rdx,%rax,4), %xmm1
	mulss	(%rcx,%rsi,4), %xmm1
	addss	%xmm1, %xmm0
	jmp	 .L11
.L2:
	leaq	(%r8,%r10,4), %rsi
	leaq	(%rdx,%r10,4), %rax
	cmpq	%r8, %rax
	seta	%r9b
	leaq	4(%rcx), %rax
	cmpq	%rdx, %rsi
	seta	%r11b
	cmpq	%r8, %rax
	seta	%al
	cmpq	%rcx, %rsi
	seta	%dil
	xorl	%esi, %esi
	testb	%r11b, %r9b
	jne	 .L12
	andb	%dil, %al
	jne	 .L12
	movl	%r10d, %esi
	andl	$-8, %esi
	leaq	-8(%rsi), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L13
	movq	%r9, %rax
	andq	$-2, %rax
	movss	(%rcx), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%edi, %edi
	xorps	%xmm1, %xmm1
	nopl	(%rax,%rax)
.L14:
	movups	(%rdx,%rdi,4), %xmm2
	movups	16(%rdx,%rdi,4), %xmm3
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm0, %xmm3
	addps	%xmm1, %xmm3
	movups	%xmm2, (%r8,%rdi,4)
	movups	%xmm3, 16(%r8,%rdi,4)
	movups	32(%rdx,%rdi,4), %xmm2
	movups	48(%rdx,%rdi,4), %xmm3
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm0, %xmm3
	addps	%xmm1, %xmm3
	movups	%xmm2, 32(%r8,%rdi,4)
	movups	%xmm3, 48(%r8,%rdi,4)
	addq	$16, %rdi
	addq	$-2, %rax
	jne	 .L14
	testb	$1, %r9b
	je	 .L15
.L19:
	movups	(%rdx,%rdi,4), %xmm0
	movups	16(%rdx,%rdi,4), %xmm1
	movss	(%rcx), %xmm2
	shufps	$0, %xmm2, %xmm2
	mulps	%xmm2, %xmm0
	xorps	%xmm3, %xmm3
	addps	%xmm3, %xmm0
	mulps	%xmm1, %xmm2
	addps	%xmm3, %xmm2
	movups	%xmm0, (%r8,%rdi,4)
	movups	%xmm2, 16(%r8,%rdi,4)
.L15:
	cmpq	%r10, %rsi
	jne	 .L12
.L0:
	popq	%rbx
	retq
.L5:
	movl	%esi, %r10d
	negl	%r10d
	xorl	%eax, %eax
	xorps	%xmm0, %xmm0
	jmp	 .L16
nopw	%cs:(%rax,%rax)
	nop
.L18:
	movss	%xmm1, (%r8,%rax,4)
	addq	$1, %rax
	addq	$-1, %r9
	je	 .L0
.L16:
	xorps	%xmm1, %xmm1
	cmpl	$2, %r9d
	jl	 .L17
	movss	(%rdx,%rax,4), %xmm1
	mulss	(%rcx), %xmm1
	addss	%xmm0, %xmm1
.L17:
	leaq	(%r10,%rax), %rdi
	testl	%edi, %edi
	js	 .L18
	movl	%edi, %edi
	movss	(%rdx,%rdi,4), %xmm2
	mulss	(%rcx,%rsi,4), %xmm2
	addss	%xmm2, %xmm1
	jmp	 .L18
.L13:
	xorl	%edi, %edi
	testb	$1, %r9b
	jne	 .L19
	jmp	 .L15