vcopy:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r15d
	movq	%rsi, %r14
	movq	%rdi, %rbx
	movl	%edx, %r12d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rbx,%r12,4), %rax
	cmpq	%r14, %rax
	jb	 .L1
	leaq	(%r14,%r12,4), %rax
	cmpq	%rbx, %rax
	jb	 .L1
	movl	%r15d, %r8d
	andl	$-32, %r8d
	je	 .L2
	movl	%r8d, %eax
	addq	$-1, %rax
	movq	%rax, %rdx
	shrq	$5, %rdx
	addq	$1, %rdx
	movl	%edx, %ecx
	andl	$3, %ecx
	cmpq	$96, %rax
	jae	 .L3
	xorl	%esi, %esi
	jmp	 .L4
.L3:
	andq	$-4, %rdx
	leaq	384(%rbx), %rdi
	leaq	384(%r14), %rax
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nop
.L5:
	movups	-272(%rax,%rsi,4), %xmm0
	movups	%xmm0, -272(%rdi,%rsi,4)
	movups	-288(%rax,%rsi,4), %xmm0
	movups	%xmm0, -288(%rdi,%rsi,4)
	movups	-304(%rax,%rsi,4), %xmm0
	movups	%xmm0, -304(%rdi,%rsi,4)
	movups	-320(%rax,%rsi,4), %xmm0
	movups	%xmm0, -320(%rdi,%rsi,4)
	movups	-384(%rax,%rsi,4), %xmm0
	movups	-368(%rax,%rsi,4), %xmm1
	movups	-352(%rax,%rsi,4), %xmm2
	movups	-336(%rax,%rsi,4), %xmm3
	movups	%xmm3, -336(%rdi,%rsi,4)
	movups	%xmm2, -352(%rdi,%rsi,4)
	movups	%xmm1, -368(%rdi,%rsi,4)
	movups	%xmm0, -384(%rdi,%rsi,4)
	movups	-256(%rax,%rsi,4), %xmm0
	movups	-240(%rax,%rsi,4), %xmm1
	movups	-224(%rax,%rsi,4), %xmm2
	movups	-208(%rax,%rsi,4), %xmm3
	movups	%xmm0, -256(%rdi,%rsi,4)
	movups	%xmm1, -240(%rdi,%rsi,4)
	movups	%xmm2, -224(%rdi,%rsi,4)
	movups	%xmm3, -208(%rdi,%rsi,4)
	movups	-192(%rax,%rsi,4), %xmm0
	movups	%xmm0, -192(%rdi,%rsi,4)
	movups	-176(%rax,%rsi,4), %xmm0
	movups	%xmm0, -176(%rdi,%rsi,4)
	movups	-160(%rax,%rsi,4), %xmm0
	movups	%xmm0, -160(%rdi,%rsi,4)
	movups	-144(%rax,%rsi,4), %xmm0
	movups	%xmm0, -144(%rdi,%rsi,4)
	movups	-128(%rax,%rsi,4), %xmm0
	movups	-112(%rax,%rsi,4), %xmm1
	movups	-96(%rax,%rsi,4), %xmm2
	movups	-80(%rax,%rsi,4), %xmm3
	movups	%xmm0, -128(%rdi,%rsi,4)
	movups	%xmm1, -112(%rdi,%rsi,4)
	movups	%xmm2, -96(%rdi,%rsi,4)
	movups	%xmm3, -80(%rdi,%rsi,4)
	movups	-64(%rax,%rsi,4), %xmm0
	movups	%xmm0, -64(%rdi,%rsi,4)
	movups	-48(%rax,%rsi,4), %xmm0
	movups	%xmm0, -48(%rdi,%rsi,4)
	movups	-32(%rax,%rsi,4), %xmm0
	movups	%xmm0, -32(%rdi,%rsi,4)
	movups	-16(%rax,%rsi,4), %xmm0
	movups	%xmm0, -16(%rdi,%rsi,4)
	movups	112(%rax,%rsi,4), %xmm0
	movups	%xmm0, 112(%rdi,%rsi,4)
	movups	96(%rax,%rsi,4), %xmm0
	movups	%xmm0, 96(%rdi,%rsi,4)
	movups	80(%rax,%rsi,4), %xmm0
	movups	%xmm0, 80(%rdi,%rsi,4)
	movups	64(%rax,%rsi,4), %xmm0
	movups	%xmm0, 64(%rdi,%rsi,4)
	movups	(%rax,%rsi,4), %xmm0
	movups	16(%rax,%rsi,4), %xmm1
	movups	32(%rax,%rsi,4), %xmm2
	movups	48(%rax,%rsi,4), %xmm3
	movups	%xmm3, 48(%rdi,%rsi,4)
	movups	%xmm2, 32(%rdi,%rsi,4)
	movups	%xmm1, 16(%rdi,%rsi,4)
	movups	%xmm0, (%rdi,%rsi,4)
	subq	$-128, %rsi
	addq	$-4, %rdx
	jne	 .L5
.L4:
	testq	%rcx, %rcx
	je	 .L2
	leaq	(%r14,%rsi,4), %rax
	leaq	(%rbx,%rsi,4), %rdx
	shlq	$7, %rcx
	xorl	%esi, %esi
	nop
.L6:
	movups	112(%rax,%rsi), %xmm0
	movups	%xmm0, 112(%rdx,%rsi)
	movups	96(%rax,%rsi), %xmm0
	movups	%xmm0, 96(%rdx,%rsi)
	movups	80(%rax,%rsi), %xmm0
	movups	%xmm0, 80(%rdx,%rsi)
	movups	64(%rax,%rsi), %xmm0
	movups	%xmm0, 64(%rdx,%rsi)
	movups	(%rax,%rsi), %xmm0
	movups	16(%rax,%rsi), %xmm1
	movups	32(%rax,%rsi), %xmm2
	movups	48(%rax,%rsi), %xmm3
	movups	%xmm3, 48(%rdx,%rsi)
	movups	%xmm2, 32(%rdx,%rsi)
	movups	%xmm1, 16(%rdx,%rsi)
	movups	%xmm0, (%rdx,%rsi)
	subq	$-128, %rsi
	cmpq	%rsi, %rcx
	jne	 .L6
.L2:
	cmpl	%r15d, %r8d
	jge	 .L7
	movslq	%r8d, %rax
	leaq	(%rbx,%rax,4), %rdi
	leaq	(%r14,%rax,4), %rsi
	leal	(,%r15,4), %edx
	andl	$124, %edx
	callq	 .L7
.L7:
	testl	%r15d, %r15d
	jle	 .L0
.L1:
	cmpl	$8, %r15d
	jb	 .L8
	leaq	(%r14,%r12,4), %rax
	cmpq	%rbx, %rax
	jbe	 .L9
	leaq	(%rbx,%r12,4), %rax
	cmpq	%r14, %rax
	jbe	 .L9
.L8:
	xorl	%eax, %eax
.L18:
	movq	%rax, %rcx
	notq	%rcx
	addq	%r12, %rcx
	movq	%r12, %rdx
	andq	$3, %rdx
	je	 .L10
	nopl	(%rax)
.L11:
	movl	(%r14,%rax,4), %esi
	movl	%esi, (%rbx,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L11
.L10:
	cmpq	$3, %rcx
	jb	 .L0
	nopl	(%rax,%rax)
.L12:
	movl	(%r14,%rax,4), %ecx
	movl	%ecx, (%rbx,%rax,4)
	movl	4(%r14,%rax,4), %ecx
	movl	%ecx, 4(%rbx,%rax,4)
	movl	8(%r14,%rax,4), %ecx
	movl	%ecx, 8(%rbx,%rax,4)
	movl	12(%r14,%rax,4), %ecx
	movl	%ecx, 12(%rbx,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r12
	jne	 .L12
	jmp	 .L0
.L9:
	movl	%r12d, %eax
	andl	$-8, %eax
	leaq	-8(%rax), %rsi
	movq	%rsi, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %ecx
	andl	$3, %ecx
	cmpq	$24, %rsi
	jae	 .L13
	xorl	%esi, %esi
	jmp	 .L14
.L13:
	andq	$-4, %rdx
	xorl	%esi, %esi
	nopw	(%rax,%rax)
.L15:
	movups	(%r14,%rsi,4), %xmm0
	movups	16(%r14,%rsi,4), %xmm1
	movups	%xmm0, (%rbx,%rsi,4)
	movups	%xmm1, 16(%rbx,%rsi,4)
	movups	32(%r14,%rsi,4), %xmm0
	movups	48(%r14,%rsi,4), %xmm1
	movups	%xmm0, 32(%rbx,%rsi,4)
	movups	%xmm1, 48(%rbx,%rsi,4)
	movups	64(%r14,%rsi,4), %xmm0
	movups	80(%r14,%rsi,4), %xmm1
	movups	%xmm0, 64(%rbx,%rsi,4)
	movups	%xmm1, 80(%rbx,%rsi,4)
	movups	96(%r14,%rsi,4), %xmm0
	movups	112(%r14,%rsi,4), %xmm1
	movups	%xmm0, 96(%rbx,%rsi,4)
	movups	%xmm1, 112(%rbx,%rsi,4)
	addq	$32, %rsi
	addq	$-4, %rdx
	jne	 .L15
.L14:
	testq	%rcx, %rcx
	je	 .L16
	leaq	(%rbx,%rsi,4), %rdx
	addq	$16, %rdx
	leaq	(%r14,%rsi,4), %rsi
	addq	$16, %rsi
	shlq	$5, %rcx
	xorl	%edi, %edi
	nopl	(%rax,%rax)
.L17:
	movups	-16(%rsi,%rdi), %xmm0
	movups	(%rsi,%rdi), %xmm1
	movups	%xmm0, -16(%rdx,%rdi)
	movups	%xmm1, (%rdx,%rdi)
	addq	$32, %rdi
	cmpq	%rdi, %rcx
	jne	 .L17
.L16:
	cmpq	%r12, %rax
	jne	 .L18
.L0:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq