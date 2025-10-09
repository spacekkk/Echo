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
	movss	(%rcx,%rsi,4), %xmm0
	mulss	(%r8), %xmm0
	xorps	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdx,%rsi,4)
	orq	$1, %rsi
.L3:
	addq	%r10, %rax
	je	 .L0
	xorps	%xmm0, %xmm0
	nopw	(%rax,%rax)
.L4:
	movss	(%rcx,%rsi,4), %xmm1
	mulss	(%r8), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdx,%rsi,4)
	movss	4(%rcx,%rsi,4), %xmm1
	mulss	(%r8), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, 4(%rdx,%rsi,4)
	addq	$2, %rsi
	cmpq	%rsi, %r10
	jne	 .L4
	jmp	 .L0
.L1:
	andl	$-2, %esi
	je	 .L5
	movl	%esi, %r11d
	movl	%edi, %r9d
	addq	$4, %rcx
	movq	$-1, %rdi
	xorl	%r10d, %r10d
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movss	%xmm0, (%rdx,%r10,4)
	subq	%rsi, %rdi
	addq	$1, %rdi
	addq	$1, %r10
	cmpq	%r9, %r10
	je	 .L0
.L6:
	leaq	(%rcx,%rdi,4), %rax
	xorps	%xmm0, %xmm0
	xorl	%esi, %esi
	jmp	 .L7
nopw	%cs:(%rax,%rax)
	nop
.L9:
	movss	-4(%rax,%rsi,4), %xmm1
	mulss	(%r8,%rsi,4), %xmm1
	addss	%xmm1, %xmm0
.L11:
	movss	(%rax,%rsi,4), %xmm1
	mulss	4(%r8,%rsi,4), %xmm1
	addss	%xmm1, %xmm0
.L10:
	addq	$2, %rsi
	cmpq	%r11, %rsi
	jae	 .L8
.L7:
	movq	%rdi, %rbx
	addq	%rsi, %rbx
	jns	 .L9
	leaq	(%rdi,%rsi), %rbx
	addq	$1, %rbx
	testq	%rbx, %rbx
	jne	 .L10
	jmp	 .L11
.L2:
	leaq	(%rdx,%r10,4), %rsi
	leaq	(%rcx,%r10,4), %rax
	cmpq	%rdx, %rax
	seta	%r9b
	leaq	4(%r8), %rax
	cmpq	%rcx, %rsi
	seta	%r11b
	cmpq	%rdx, %rax
	seta	%al
	cmpq	%r8, %rsi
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
	movss	(%r8), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%edi, %edi
	xorps	%xmm1, %xmm1
	nop
.L14:
	movups	(%rcx,%rdi,4), %xmm2
	movups	16(%rcx,%rdi,4), %xmm3
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm0, %xmm3
	addps	%xmm1, %xmm3
	movups	%xmm2, (%rdx,%rdi,4)
	movups	%xmm3, 16(%rdx,%rdi,4)
	movups	32(%rcx,%rdi,4), %xmm2
	movups	48(%rcx,%rdi,4), %xmm3
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm0, %xmm3
	addps	%xmm1, %xmm3
	movups	%xmm2, 32(%rdx,%rdi,4)
	movups	%xmm3, 48(%rdx,%rdi,4)
	addq	$16, %rdi
	addq	$-2, %rax
	jne	 .L14
	testb	$1, %r9b
	je	 .L15
.L17:
	movups	(%rcx,%rdi,4), %xmm0
	movups	16(%rcx,%rdi,4), %xmm1
	movss	(%r8), %xmm2
	shufps	$0, %xmm2, %xmm2
	mulps	%xmm2, %xmm0
	xorps	%xmm3, %xmm3
	addps	%xmm3, %xmm0
	mulps	%xmm1, %xmm2
	addps	%xmm3, %xmm2
	movups	%xmm0, (%rdx,%rdi,4)
	movups	%xmm2, 16(%rdx,%rdi,4)
.L15:
	cmpq	%r10, %rsi
	jne	 .L12
.L0:
	popq	%rbx
	retq
.L5:
	movl	%edi, %eax
	shlq	$2, %rax
	movq	%rdx, %rdi
	xorl	%esi, %esi
	movq	%rax, %rdx
	callq	 .L16
.L16:
	popq	%rbx
	retq
.L13:
	xorl	%edi, %edi
	testb	$1, %r9b
	jne	 .L17
	jmp	 .L15