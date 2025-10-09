convol:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r8d, %r8d
	jle	 .L0
	cmpl	$1, %r8d
	jne	 .L1
	movl	%ecx, %r9d
	cmpl	$8, %ecx
	jae	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
.L1:
	leal	-1(%r8), %eax
	andl	$-2, %eax
	je	 .L4
	movl	%eax, %r9d
	movl	%ecx, %r11d
	addq	$-1, %r9
	movq	%r9, %r14
	shrq	%r14
	addq	$1, %r14
	movq	%r14, %r10
	andq	$-2, %r10
	leaq	12(%rsi), %rcx
	xorl	%r15d, %r15d
	jmp	 .L5
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movss	%xmm0, (%rdi,%r15,4)
	addq	$1, %r15
	addq	$4, %rcx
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
	movss	-12(%rcx,%rax,4), %xmm1
	movss	-8(%rcx,%rax,4), %xmm2
	mulss	4(%rdx,%rax,4), %xmm2
	mulss	(%rdx,%rax,4), %xmm1
	addss	%xmm2, %xmm1
	addss	%xmm0, %xmm1
	movss	-4(%rcx,%rax,4), %xmm0
	movss	(%rcx,%rax,4), %xmm2
	mulss	12(%rdx,%rax,4), %xmm2
	mulss	8(%rdx,%rax,4), %xmm0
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
	movss	(%rsi,%r12,4), %xmm1
	movss	4(%rsi,%r12,4), %xmm2
	orq	$4, %rbx
	mulss	(%rdx,%rbx), %xmm2
	mulss	(%rdx,%rax,4), %xmm1
	addss	%xmm2, %xmm1
	addss	%xmm1, %xmm0
	addq	$2, %rax
.L9:
	cmpl	%r8d, %eax
	jge	 .L10
	andl	$-2, %eax
	leaq	(%rax,%r15), %rbx
	movss	(%rsi,%rbx,4), %xmm1
	mulss	(%rdx,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	jmp	 .L10
.L2:
	leaq	(%rdi,%r9,4), %rcx
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	seta	%r10b
	leaq	4(%rdx), %rax
	cmpq	%rsi, %rcx
	seta	%bl
	cmpq	%rdi, %rax
	seta	%al
	cmpq	%rdx, %rcx
	seta	%r8b
	xorl	%ecx, %ecx
	testb	%bl, %r10b
	jne	 .L3
	andb	%r8b, %al
	jne	 .L3
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L11
	movq	%r8, %rax
	andq	$-2, %rax
	movss	(%rdx), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
.L12:
	movups	(%rsi,%rbx,4), %xmm2
	movups	16(%rsi,%rbx,4), %xmm3
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm0, %xmm3
	addps	%xmm1, %xmm3
	movups	%xmm2, (%rdi,%rbx,4)
	movups	%xmm3, 16(%rdi,%rbx,4)
	movups	32(%rsi,%rbx,4), %xmm2
	movups	48(%rsi,%rbx,4), %xmm3
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm0, %xmm3
	addps	%xmm1, %xmm3
	movups	%xmm2, 32(%rdi,%rbx,4)
	movups	%xmm3, 48(%rdi,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rax
	jne	 .L12
	testb	$1, %r8b
	je	 .L13
.L23:
	movups	(%rsi,%rbx,4), %xmm0
	movups	16(%rsi,%rbx,4), %xmm1
	movss	(%rdx), %xmm2
	shufps	$0, %xmm2, %xmm2
	mulps	%xmm2, %xmm0
	xorps	%xmm3, %xmm3
	addps	%xmm3, %xmm0
	mulps	%xmm1, %xmm2
	addps	%xmm3, %xmm2
	movups	%xmm0, (%rdi,%rbx,4)
	movups	%xmm2, 16(%rdi,%rbx,4)
.L13:
	cmpq	%r9, %rcx
	je	 .L0
.L3:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L14
	movss	(%rsi,%rcx,4), %xmm0
	mulss	(%rdx), %xmm0
	xorps	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	orq	$1, %rcx
.L14:
	addq	%r9, %rax
	je	 .L0
	xorps	%xmm0, %xmm0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L15:
	movss	(%rsi,%rcx,4), %xmm1
	mulss	(%rdx), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	movss	4(%rsi,%rcx,4), %xmm1
	mulss	(%rdx), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, 4(%rdi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r9
	jne	 .L15
	jmp	 .L0
.L4:
	movl	%ecx, %r9d
	cmpl	$8, %ecx
	jae	 .L16
	xorl	%ecx, %ecx
.L19:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L17
	movss	(%rsi,%rcx,4), %xmm0
	mulss	(%rdx), %xmm0
	xorps	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	orq	$1, %rcx
.L17:
	addq	%r9, %rax
	je	 .L0
	xorps	%xmm0, %xmm0
	nop
.L18:
	movss	(%rsi,%rcx,4), %xmm1
	mulss	(%rdx), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	movss	4(%rsi,%rcx,4), %xmm1
	mulss	(%rdx), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, 4(%rdi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r9
	jne	 .L18
	jmp	 .L0
.L16:
	leaq	(%rdi,%r9,4), %rcx
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	seta	%r10b
	leaq	4(%rdx), %rax
	cmpq	%rsi, %rcx
	seta	%bl
	cmpq	%rdi, %rax
	seta	%al
	cmpq	%rdx, %rcx
	seta	%r8b
	xorl	%ecx, %ecx
	testb	%bl, %r10b
	jne	 .L19
	andb	%r8b, %al
	jne	 .L19
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L20
	movq	%r8, %rax
	andq	$-2, %rax
	movss	(%rdx), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
	nopl	(%rax)
.L21:
	movups	(%rsi,%rbx,4), %xmm2
	movups	16(%rsi,%rbx,4), %xmm3
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm0, %xmm3
	addps	%xmm1, %xmm3
	movups	%xmm2, (%rdi,%rbx,4)
	movups	%xmm3, 16(%rdi,%rbx,4)
	movups	32(%rsi,%rbx,4), %xmm2
	movups	48(%rsi,%rbx,4), %xmm3
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm0, %xmm3
	addps	%xmm1, %xmm3
	movups	%xmm2, 32(%rdi,%rbx,4)
	movups	%xmm3, 48(%rdi,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rax
	jne	 .L21
	jmp	 .L22
.L11:
	xorl	%ebx, %ebx
	testb	$1, %r8b
	jne	 .L23
	jmp	 .L13
.L20:
	xorl	%ebx, %ebx
.L22:
	testb	$1, %r8b
	je	 .L24
	movups	(%rsi,%rbx,4), %xmm0
	movups	16(%rsi,%rbx,4), %xmm1
	movss	(%rdx), %xmm2
	shufps	$0, %xmm2, %xmm2
	mulps	%xmm2, %xmm0
	xorps	%xmm3, %xmm3
	addps	%xmm3, %xmm0
	mulps	%xmm1, %xmm2
	addps	%xmm3, %xmm2
	movups	%xmm0, (%rdi,%rbx,4)
	movups	%xmm2, 16(%rdi,%rbx,4)
.L24:
	cmpq	%r9, %rcx
	jne	 .L19
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq