convol:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	movq	%rdx, %r14
	movl	%edi, %edx
	cmpl	$1, %esi
	jne	 .L1
	movq	$-1, %r9
	cmpl	$8, %edi
	jae	 .L2
	xorl	%esi, %esi
.L12:
	movq	%rsi, %rdi
	notq	%rdi
	testb	$1, %dl
	je	 .L3
	movss	(%r14,%r9,4), %xmm0
	mulss	(%rcx), %xmm0
	movss	%xmm0, (%r8,%rsi,4)
	orq	$1, %rsi
	addq	$1, %r9
.L3:
	addq	%rdx, %rdi
	je	 .L0
	subq	%rsi, %rdx
	leaq	(%r8,%rsi,4), %rsi
	addq	$4, %rsi
	leaq	(%r14,%r9,4), %rax
	addq	$4, %rax
	xorl	%edi, %edi
	nopl	(%rax)
.L4:
	movss	-4(%rax,%rdi,4), %xmm0
	mulss	(%rcx), %xmm0
	movss	%xmm0, -4(%rsi,%rdi,4)
	movss	(%rax,%rdi,4), %xmm0
	mulss	(%rcx), %xmm0
	movss	%xmm0, (%rsi,%rdi,4)
	addq	$2, %rdi
	cmpq	%rdi, %rdx
	jne	 .L4
	jmp	 .L0
.L1:
	movl	%esi, %eax
	andl	$-2, %eax
	je	 .L5
	movl	%eax, %r11d
	addq	$-1, %r11
	movq	%r11, %r10
	shrq	%r10
	addq	$1, %r10
	movq	%r10, %r9
	andq	$-2, %r9
	testb	$1, %sil
	jne	 .L6
	leaq	8(%r14), %rbx
	movq	$-1, %r15
	xorl	%eax, %eax
	jmp	 .L7
	nopl	(%rax,%rax)
.L11:
	movss	%xmm0, (%r8,%rax,4)
	addq	$1, %rax
	addq	$1, %r15
	addq	$4, %rbx
	cmpq	%rdx, %rax
	je	 .L0
.L7:
	xorps	%xmm0, %xmm0
	cmpq	$1, %r11
	jne	 .L8
	xorl	%esi, %esi
	jmp	 .L9
	nopl	(%rax,%rax)
.L8:
	movq	%r9, %rdi
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nop
.L10:
	movss	-12(%rbx,%rsi,4), %xmm1
	movss	-8(%rbx,%rsi,4), %xmm2
	mulss	4(%rcx,%rsi,4), %xmm2
	mulss	(%rcx,%rsi,4), %xmm1
	addss	%xmm2, %xmm1
	addss	%xmm0, %xmm1
	movss	-4(%rbx,%rsi,4), %xmm0
	movss	(%rbx,%rsi,4), %xmm2
	mulss	12(%rcx,%rsi,4), %xmm2
	mulss	8(%rcx,%rsi,4), %xmm0
	addss	%xmm2, %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rsi
	addq	$-2, %rdi
	jne	 .L10
.L9:
	testb	$1, %r10b
	je	 .L11
	leaq	(%r15,%rsi), %r12
	leaq	(,%rsi,4), %rdi
	movss	(%r14,%r12,4), %xmm1
	movss	4(%r14,%r12,4), %xmm2
	orq	$4, %rdi
	mulss	(%rcx,%rdi), %xmm2
	mulss	(%rcx,%rsi,4), %xmm1
	addss	%xmm2, %xmm1
	addss	%xmm1, %xmm0
	jmp	 .L11
.L2:
	leaq	(%r8,%rdx,4), %rsi
	leaq	-4(%r14), %rdi
	leaq	(%r14,%rdx,4), %rbx
	addq	$-4, %rbx
	leaq	4(%rcx), %rax
	cmpq	%r8, %rbx
	seta	%r10b
	cmpq	%rsi, %rdi
	setb	%r11b
	cmpq	%r8, %rax
	seta	%bl
	cmpq	%rcx, %rsi
	seta	%dil
	xorl	%esi, %esi
	testb	%r11b, %r10b
	jne	 .L12
	andb	%dil, %bl
	jne	 .L12
	movl	%edx, %esi
	andl	$-8, %esi
	leaq	-8(%rsi), %rax
	movq	%rax, %rbx
	shrq	$3, %rbx
	addq	$1, %rbx
	testq	%rax, %rax
	je	 .L13
	movq	%rbx, %rdi
	andq	$-2, %rdi
	movss	(%rcx), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L14:
	movups	-4(%r14,%rax,4), %xmm1
	movups	12(%r14,%rax,4), %xmm2
	mulps	%xmm0, %xmm1
	mulps	%xmm0, %xmm2
	movups	%xmm1, (%r8,%rax,4)
	movups	%xmm2, 16(%r8,%rax,4)
	movups	28(%r14,%rax,4), %xmm1
	movups	44(%r14,%rax,4), %xmm2
	mulps	%xmm0, %xmm1
	mulps	%xmm0, %xmm2
	movups	%xmm1, 32(%r8,%rax,4)
	movups	%xmm2, 48(%r8,%rax,4)
	addq	$16, %rax
	addq	$-2, %rdi
	jne	 .L14
	testb	$1, %bl
	je	 .L15
.L27:
	movups	-4(%r14,%rax,4), %xmm0
	movups	12(%r14,%rax,4), %xmm1
	movss	(%rcx), %xmm2
	shufps	$0, %xmm2, %xmm2
	mulps	%xmm2, %xmm0
	mulps	%xmm1, %xmm2
	movups	%xmm0, (%r8,%rax,4)
	movups	%xmm2, 16(%r8,%rax,4)
.L15:
	cmpq	%rdx, %rsi
	je	 .L0
	leaq	-1(%rsi), %r9
	jmp	 .L12
.L5:
	testb	$1, %sil
	jne	 .L16
	shlq	$2, %rdx
	movq	%r8, %rdi
	xorl	%esi, %esi
	callq	 .L17
.L17:
	jmp	 .L0
.L6:
	leaq	8(%r14), %rsi
	movq	$-1, %r12
	xorl	%r15d, %r15d
	jmp	 .L18
	nop
.L23:
	movss	%xmm0, (%r8,%r15,4)
	addq	$1, %r15
	addq	$1, %r12
	addq	$4, %rsi
	cmpq	%rdx, %r15
	je	 .L0
.L18:
	xorps	%xmm0, %xmm0
	cmpq	$1, %r11
	jne	 .L19
	xorl	%eax, %eax
	jmp	 .L20
	nopl	(%rax,%rax)
.L19:
	movq	%r9, %rbx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L21:
	movss	-12(%rsi,%rax,4), %xmm1
	movss	-8(%rsi,%rax,4), %xmm2
	mulss	4(%rcx,%rax,4), %xmm2
	mulss	(%rcx,%rax,4), %xmm1
	addss	%xmm2, %xmm1
	addss	%xmm0, %xmm1
	movss	-4(%rsi,%rax,4), %xmm0
	movss	(%rsi,%rax,4), %xmm2
	mulss	12(%rcx,%rax,4), %xmm2
	mulss	8(%rcx,%rax,4), %xmm0
	addss	%xmm2, %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rax
	addq	$-2, %rbx
	jne	 .L21
.L20:
	testb	$1, %r10b
	je	 .L22
	leaq	(%r12,%rax), %rbx
	leaq	(,%rax,4), %rdi
	movss	(%r14,%rbx,4), %xmm1
	movss	4(%r14,%rbx,4), %xmm2
	orq	$4, %rdi
	mulss	(%rcx,%rdi), %xmm2
	mulss	(%rcx,%rax,4), %xmm1
	addss	%xmm2, %xmm1
	addss	%xmm1, %xmm0
	addq	$2, %rax
.L22:
	testq	%r12, %r12
	js	 .L23
	andl	$-2, %eax
	leaq	(%r12,%rax), %rbx
	movss	(%r14,%rbx,4), %xmm1
	mulss	(%rcx,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	jmp	 .L23
.L16:
	movl	$0, (%r8)
	cmpl	$1, %edi
	je	 .L0
	leaq	-1(%rdx), %r9
	movl	$1, %eax
	cmpq	$8, %r9
	jae	 .L24
	xorl	%esi, %esi
.L28:
	movq	%rax, %rdi
	notq	%rdi
	testb	$1, %dl
	jne	 .L25
	movss	(%r14,%rsi,4), %xmm0
	mulss	(%rcx), %xmm0
	xorps	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%r8,%rax,4)
	addq	$1, %rax
	orq	$1, %rsi
.L25:
	addq	%rdx, %rdi
	je	 .L0
	subq	%rax, %rdx
	leaq	(%r8,%rax,4), %rax
	addq	$4, %rax
	leaq	(%r14,%rsi,4), %rsi
	addq	$4, %rsi
	xorl	%edi, %edi
	xorps	%xmm0, %xmm0
nopw	%cs:(%rax,%rax)
	nop
.L26:
	movss	-4(%rsi,%rdi,4), %xmm1
	mulss	(%rcx), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, -4(%rax,%rdi,4)
	movss	(%rsi,%rdi,4), %xmm1
	mulss	(%rcx), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rax,%rdi,4)
	addq	$2, %rdi
	cmpq	%rdi, %rdx
	jne	 .L26
	jmp	 .L0
.L13:
	xorl	%eax, %eax
	testb	$1, %bl
	jne	 .L27
	jmp	 .L15
.L24:
	leaq	4(%r8), %rsi
	leaq	(%r8,%rdx,4), %rdi
	leaq	(%r14,%rdx,4), %rbx
	addq	$-4, %rbx
	cmpq	%rbx, %rsi
	setb	%r10b
	cmpq	%r14, %rdi
	seta	%r11b
	cmpq	%rcx, %r8
	setb	%bl
	cmpq	%rcx, %rdi
	seta	%dil
	xorl	%esi, %esi
	testb	%r11b, %r10b
	jne	 .L28
	andb	%dil, %bl
	jne	 .L28
	movq	%r9, %rsi
	andq	$-8, %rsi
	leaq	-8(%rsi), %rax
	movq	%rax, %rdi
	shrq	$3, %rdi
	addq	$1, %rdi
	testq	%rax, %rax
	je	 .L29
	movq	%rdi, %rax
	andq	$-2, %rax
	movss	(%rcx), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%ebx, %ebx
	xorps	%xmm1, %xmm1
.L30:
	movups	(%r14,%rbx,4), %xmm2
	movups	16(%r14,%rbx,4), %xmm3
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm0, %xmm3
	addps	%xmm1, %xmm3
	movups	%xmm2, 4(%r8,%rbx,4)
	movups	%xmm3, 20(%r8,%rbx,4)
	movups	32(%r14,%rbx,4), %xmm2
	movups	48(%r14,%rbx,4), %xmm3
	mulps	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm0, %xmm3
	addps	%xmm1, %xmm3
	movups	%xmm2, 36(%r8,%rbx,4)
	movups	%xmm3, 52(%r8,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rax
	jne	 .L30
	jmp	 .L31
.L29:
	xorl	%ebx, %ebx
.L31:
	testb	$1, %dil
	je	 .L32
	leaq	(,%rbx,4), %rax
	movups	(%r14,%rbx,4), %xmm0
	movups	16(%r14,%rbx,4), %xmm1
	movss	(%rcx), %xmm2
	shufps	$0, %xmm2, %xmm2
	mulps	%xmm2, %xmm0
	xorps	%xmm3, %xmm3
	addps	%xmm3, %xmm0
	mulps	%xmm1, %xmm2
	addps	%xmm3, %xmm2
	orq	$4, %rax
	movups	%xmm0, (%r8,%rax)
	movups	%xmm2, 16(%r8,%rax)
.L32:
	cmpq	%rsi, %r9
	jne	 .L33
.L0:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.L33:
	leaq	1(%rsi), %rax
	jmp	 .L28