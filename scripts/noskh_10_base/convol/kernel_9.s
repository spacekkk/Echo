convol:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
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
	jmp	 .L3
.L1:
	movl	%esi, %eax
	andl	$-2, %eax
	je	 .L4
	movl	%eax, %r9d
	movl	%edi, %r11d
	addq	$-1, %r9
	movq	%r9, %r14
	shrq	%r14
	addq	$1, %r14
	movq	%r14, %r10
	andq	$-2, %r10
	leaq	12(%rcx), %rdi
	xorl	%r15d, %r15d
	jmp	 .L5
	nop
.L10:
	movss	%xmm0, (%rdx,%r15,4)
	addq	$1, %r15
	addq	$4, %rdi
	cmpq	%r11, %r15
	je	 .L0
.L5:
	xorps	%xmm0, %xmm0
	cmpq	$1, %r9
	jne	 .L6
	xorl	%eax, %eax
	jmp	 .L7
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movq	%r10, %rbx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movss	-12(%rdi,%rax,4), %xmm1
	movss	-8(%rdi,%rax,4), %xmm2
	mulss	4(%r8,%rax,4), %xmm2
	mulss	(%r8,%rax,4), %xmm1
	addss	%xmm2, %xmm1
	addss	%xmm0, %xmm1
	movss	-4(%rdi,%rax,4), %xmm0
	movss	(%rdi,%rax,4), %xmm2
	mulss	12(%r8,%rax,4), %xmm2
	mulss	8(%r8,%rax,4), %xmm0
	addss	%xmm2, %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rax
	addq	$-2, %rbx
	jne	 .L8
.L7:
	testb	$1, %r14b
	je	 .L9
	leaq	(%rax,%r15), %r12
	leaq	(,%rax,4), %rbx
	movss	(%rcx,%r12,4), %xmm1
	movss	4(%rcx,%r12,4), %xmm2
	orq	$4, %rbx
	mulss	(%r8,%rbx), %xmm2
	mulss	(%r8,%rax,4), %xmm1
	addss	%xmm2, %xmm1
	addss	%xmm1, %xmm0
	addq	$2, %rax
.L9:
	cmpl	%esi, %eax
	jge	 .L10
	andl	$-2, %eax
	leaq	(%rax,%r15), %rbx
	movss	(%rcx,%rbx,4), %xmm1
	mulss	(%r8,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	jmp	 .L10
.L2:
	leaq	(%rdx,%r10,4), %rsi
	leaq	(%rcx,%r10,4), %rax
	cmpq	%rdx, %rax
	seta	%r9b
	leaq	4(%r8), %rax
	cmpq	%rcx, %rsi
	seta	%bl
	cmpq	%rdx, %rax
	seta	%al
	cmpq	%r8, %rsi
	seta	%dil
	xorl	%esi, %esi
	testb	%bl, %r9b
	jne	 .L3
	andb	%dil, %al
	jne	 .L3
	movl	%r10d, %esi
	andl	$-8, %esi
	leaq	-8(%rsi), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L11
	movq	%r9, %rbx
	andq	$-2, %rbx
	movss	(%r8), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%edi, %edi
nopw	%cs:(%rax,%rax)
	nop
.L12:
	movups	(%rcx,%rdi,4), %xmm1
	movups	16(%rcx,%rdi,4), %xmm2
	mulps	%xmm0, %xmm1
	mulps	%xmm0, %xmm2
	movups	%xmm1, (%rdx,%rdi,4)
	movups	%xmm2, 16(%rdx,%rdi,4)
	movups	32(%rcx,%rdi,4), %xmm1
	movups	48(%rcx,%rdi,4), %xmm2
	mulps	%xmm0, %xmm1
	mulps	%xmm0, %xmm2
	movups	%xmm1, 32(%rdx,%rdi,4)
	movups	%xmm2, 48(%rdx,%rdi,4)
	addq	$16, %rdi
	addq	$-2, %rbx
	jne	 .L12
	testb	$1, %r9b
	je	 .L13
.L24:
	movups	(%rcx,%rdi,4), %xmm0
	movups	16(%rcx,%rdi,4), %xmm1
	movss	(%r8), %xmm2
	shufps	$0, %xmm2, %xmm2
	mulps	%xmm2, %xmm0
	mulps	%xmm1, %xmm2
	movups	%xmm0, (%rdx,%rdi,4)
	movups	%xmm2, 16(%rdx,%rdi,4)
.L13:
	cmpq	%r10, %rsi
	je	 .L0
.L3:
	movq	%rsi, %rdi
	notq	%rdi
	addq	%r10, %rdi
	movq	%r10, %rax
	andq	$3, %rax
	je	 .L14
	nop
.L15:
	movss	(%rcx,%rsi,4), %xmm0
	mulss	(%r8), %xmm0
	movss	%xmm0, (%rdx,%rsi,4)
	addq	$1, %rsi
	addq	$-1, %rax
	jne	 .L15
.L14:
	cmpq	$3, %rdi
	jb	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L16:
	movss	(%rcx,%rsi,4), %xmm0
	mulss	(%r8), %xmm0
	movss	%xmm0, (%rdx,%rsi,4)
	movss	4(%rcx,%rsi,4), %xmm0
	mulss	(%r8), %xmm0
	movss	%xmm0, 4(%rdx,%rsi,4)
	movss	8(%rcx,%rsi,4), %xmm0
	mulss	(%r8), %xmm0
	movss	%xmm0, 8(%rdx,%rsi,4)
	movss	12(%rcx,%rsi,4), %xmm0
	mulss	(%r8), %xmm0
	movss	%xmm0, 12(%rdx,%rsi,4)
	addq	$4, %rsi
	cmpq	%rsi, %r10
	jne	 .L16
	jmp	 .L0
.L4:
	movl	%edi, %eax
	cmpl	$8, %edi
	jae	 .L17
	xorl	%esi, %esi
.L20:
	movq	%rsi, %rdi
	notq	%rdi
	testb	$1, %al
	je	 .L18
	movss	(%rcx,%rsi,4), %xmm0
	mulss	(%r8), %xmm0
	xorps	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdx,%rsi,4)
	orq	$1, %rsi
.L18:
	addq	%rax, %rdi
	je	 .L0
	xorps	%xmm0, %xmm0
	nopl	(%rax)
.L19:
	movss	(%rcx,%rsi,4), %xmm1
	mulss	(%r8), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdx,%rsi,4)
	movss	4(%rcx,%rsi,4), %xmm1
	mulss	(%r8), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, 4(%rdx,%rsi,4)
	addq	$2, %rsi
	cmpq	%rsi, %rax
	jne	 .L19
	jmp	 .L0
.L17:
	leaq	(%rdx,%rax,4), %rsi
	leaq	(%rcx,%rax,4), %rdi
	cmpq	%rdx, %rdi
	seta	%r9b
	leaq	4(%r8), %rdi
	cmpq	%rcx, %rsi
	seta	%r10b
	cmpq	%rdx, %rdi
	seta	%bl
	cmpq	%r8, %rsi
	seta	%dil
	xorl	%esi, %esi
	testb	%r10b, %r9b
	jne	 .L20
	andb	%dil, %bl
	jne	 .L20
	movl	%eax, %esi
	andl	$-8, %esi
	leaq	-8(%rsi), %rdi
	movq	%rdi, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rdi, %rdi
	je	 .L21
	movq	%r9, %rbx
	andq	$-2, %rbx
	movss	(%r8), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%edi, %edi
	xorps	%xmm1, %xmm1
	nop
.L22:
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
	addq	$-2, %rbx
	jne	 .L22
	jmp	 .L23
.L11:
	xorl	%edi, %edi
	testb	$1, %r9b
	jne	 .L24
	jmp	 .L13
.L21:
	xorl	%edi, %edi
.L23:
	testb	$1, %r9b
	je	 .L25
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
.L25:
	cmpq	%rax, %rsi
	jne	 .L20
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq