mem_cpy:
	.cfi_startproc
	pushq	%rbx
	movq	%rdi, %rbx
	testq	%rdx, %rdx
	je	 .L0
	leaq	(%rbx,%rdx), %rax
	cmpq	%rsi, %rax
	jbe	 .L1
	leaq	(%rsi,%rdx), %rcx
	cmpq	%rbx, %rcx
	jbe	 .L1
	cmpq	$8, %rdx
	jb	 .L2
	cmpq	%rbx, %rcx
	jbe	 .L3
	cmpq	%rsi, %rax
	jbe	 .L3
.L2:
	xorl	%eax, %eax
.L22:
	movq	%rax, %r8
	notq	%r8
	addq	%rdx, %r8
	movq	%rdx, %rdi
	andq	$3, %rdi
	je	 .L4
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movzbl	(%rsi,%rax), %ecx
	movb	%cl, (%rbx,%rax)
	addq	$1, %rax
	addq	$-1, %rdi
	jne	 .L5
.L4:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L6:
	movzbl	(%rsi,%rax), %ecx
	movb	%cl, (%rbx,%rax)
	movzbl	1(%rsi,%rax), %ecx
	movb	%cl, 1(%rbx,%rax)
	movzbl	2(%rsi,%rax), %ecx
	movb	%cl, 2(%rbx,%rax)
	movzbl	3(%rsi,%rax), %ecx
	movb	%cl, 3(%rbx,%rax)
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	 .L6
.L0:
	movq	%rbx, %rax
	popq	%rbx
	retq
.L1:
	cmpq	$32, %rdx
	jb	 .L7
	movl	%edx, %r8d
	andl	$31, %r8d
	movq	%rdx, %rcx
	shrq	$5, %rcx
	leaq	-1(%rcx), %rax
	movl	%ecx, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	 .L8
	xorl	%edi, %edi
	jmp	 .L9
.L7:
	movq	%rbx, %rdi
	callq	 .L10
.L10:
	movq	%rbx, %rax
	popq	%rbx
	retq
.L3:
	cmpq	$32, %rdx
	jae	 .L11
	xorl	%eax, %eax
	jmp	 .L12
.L8:
	andq	$-4, %rcx
	movl	$96, %eax
	xorl	%edi, %edi
nopw	%cs:(%rax,%rax)
	nop
.L13:
	movups	-96(%rsi,%rax), %xmm0
	movups	-80(%rsi,%rax), %xmm1
	movups	%xmm1, -80(%rbx,%rax)
	movups	%xmm0, -96(%rbx,%rax)
	movups	-64(%rsi,%rax), %xmm0
	movups	-48(%rsi,%rax), %xmm1
	movups	%xmm1, -48(%rbx,%rax)
	movups	%xmm0, -64(%rbx,%rax)
	movups	-32(%rsi,%rax), %xmm0
	movups	-16(%rsi,%rax), %xmm1
	movups	%xmm1, -16(%rbx,%rax)
	movups	%xmm0, -32(%rbx,%rax)
	movups	(%rsi,%rax), %xmm0
	movups	16(%rsi,%rax), %xmm1
	movups	%xmm0, (%rbx,%rax)
	movups	%xmm1, 16(%rbx,%rax)
	addq	$4, %rdi
	subq	$-128, %rax
	cmpq	%rdi, %rcx
	jne	 .L13
.L9:
	testq	%r9, %r9
	je	 .L14
	shlq	$5, %rdi
	leaq	(%rsi,%rdi), %rax
	addq	%rbx, %rdi
	shlq	$5, %r9
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L15:
	movups	(%rax,%rcx), %xmm0
	movups	16(%rax,%rcx), %xmm1
	movups	%xmm1, 16(%rdi,%rcx)
	movups	%xmm0, (%rdi,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %r9
	jne	 .L15
.L14:
	testq	%r8, %r8
	je	 .L0
	andq	$-32, %rdx
	leaq	(%rbx,%rdx), %rdi
	addq	%rdx, %rsi
	movq	%r8, %rdx
	callq	 .L16
.L16:
	movq	%rbx, %rax
	popq	%rbx
	retq
.L11:
	movq	%rdx, %rax
	andq	$-32, %rax
	leaq	-32(%rax), %rcx
	movq	%rcx, %rdi
	shrq	$5, %rdi
	addq	$1, %rdi
	movl	%edi, %r8d
	andl	$3, %r8d
	cmpq	$96, %rcx
	jae	 .L17
	xorl	%ecx, %ecx
	jmp	 .L18
.L17:
	andq	$-4, %rdi
	xorl	%ecx, %ecx
	nopl	(%rax)
.L19:
	movups	(%rsi,%rcx), %xmm0
	movups	16(%rsi,%rcx), %xmm1
	movups	%xmm0, (%rbx,%rcx)
	movups	%xmm1, 16(%rbx,%rcx)
	movups	32(%rsi,%rcx), %xmm0
	movups	48(%rsi,%rcx), %xmm1
	movups	%xmm0, 32(%rbx,%rcx)
	movups	%xmm1, 48(%rbx,%rcx)
	movups	64(%rsi,%rcx), %xmm0
	movups	80(%rsi,%rcx), %xmm1
	movups	%xmm0, 64(%rbx,%rcx)
	movups	%xmm1, 80(%rbx,%rcx)
	movups	96(%rsi,%rcx), %xmm0
	movups	112(%rsi,%rcx), %xmm1
	movups	%xmm0, 96(%rbx,%rcx)
	movups	%xmm1, 112(%rbx,%rcx)
	subq	$-128, %rcx
	addq	$-4, %rdi
	jne	 .L19
.L18:
	testq	%r8, %r8
	je	 .L20
	leaq	(%rbx,%rcx), %r9
	addq	$16, %r9
	addq	%rsi, %rcx
	addq	$16, %rcx
	shlq	$5, %r8
	xorl	%edi, %edi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L21:
	movups	-16(%rcx,%rdi), %xmm0
	movups	(%rcx,%rdi), %xmm1
	movups	%xmm0, -16(%r9,%rdi)
	movups	%xmm1, (%r9,%rdi)
	addq	$32, %rdi
	cmpq	%rdi, %r8
	jne	 .L21
.L20:
	cmpq	%rdx, %rax
	je	 .L0
	testb	$24, %dl
	je	 .L22
.L12:
	movq	%rax, %rcx
	movq	%rdx, %rax
	andq	$-8, %rax
	nopl	(%rax)
.L23:
	movq	(%rsi,%rcx), %rdi
	movq	%rdi, (%rbx,%rcx)
	addq	$8, %rcx
	cmpq	%rcx, %rax
	jne	 .L23
	cmpq	%rdx, %rax
	je	 .L0
	jmp	 .L22