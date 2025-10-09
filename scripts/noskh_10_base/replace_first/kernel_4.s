replace_first:
	.cfi_startproc
	pushq	%rbx
	testq	%rsi, %rsi
	je	 .L0
	movl	(%rdi), %r10d
	movq	%rsi, %rdx
	andq	$-8, %rdx
	cmpq	$8, %rsi
	movq	%rdx, %rcx
	cmovbq	%rsi, %rcx
	testq	%rcx, %rcx
	je	 .L1
	cmpq	$8, %rcx
	jae	 .L2
	xorl	%edx, %edx
	jmp	 .L3
.L2:
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rdx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	movl	%r9d, %r8d
	andl	$7, %r8d
	cmpq	$56, %rax
	jae	 .L4
	xorl	%eax, %eax
	jmp	 .L5
.L4:
	andq	$-8, %r9
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L6:
	movdqu	%xmm0, (%rdi,%rax,4)
	movdqu	%xmm0, 16(%rdi,%rax,4)
	movdqu	%xmm0, 32(%rdi,%rax,4)
	movdqu	%xmm0, 48(%rdi,%rax,4)
	movdqu	%xmm0, 64(%rdi,%rax,4)
	movdqu	%xmm0, 80(%rdi,%rax,4)
	movdqu	%xmm0, 96(%rdi,%rax,4)
	movdqu	%xmm0, 112(%rdi,%rax,4)
	movdqu	%xmm0, 128(%rdi,%rax,4)
	movdqu	%xmm0, 144(%rdi,%rax,4)
	movdqu	%xmm0, 160(%rdi,%rax,4)
	movdqu	%xmm0, 176(%rdi,%rax,4)
	movdqu	%xmm0, 192(%rdi,%rax,4)
	movdqu	%xmm0, 208(%rdi,%rax,4)
	movdqu	%xmm0, 224(%rdi,%rax,4)
	movdqu	%xmm0, 240(%rdi,%rax,4)
	addq	$64, %rax
	addq	$-8, %r9
	jne	 .L6
.L5:
	testq	%r8, %r8
	je	 .L7
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%ebx, %ebx
	nopl	(%rax,%rax)
.L8:
	movdqu	%xmm0, -16(%rax,%rbx)
	movdqu	%xmm0, (%rax,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r8
	jne	 .L8
	jmp	 .L7
.L3:
	movl	%r10d, (%rdi,%rdx,4)
	addq	$1, %rdx
.L7:
	cmpq	%rdx, %rcx
	jne	 .L3
.L1:
	cmpq	%rsi, %rcx
	jae	 .L0
	movq	%rsi, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L9
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %r11d
	andl	$3, %r11d
	cmpq	$24, %rdx
	jae	 .L10
	xorl	%edx, %edx
	jmp	 .L11
.L10:
	movabsq	$4611686018427387896, %rdx
	orq	$4, %rdx
	andq	%rdx, %rax
	leaq	(%rdi,%rcx,4), %rbx
	addq	$112, %rbx
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L12:
	movdqu	%xmm0, -112(%rbx,%rdx,4)
	movdqu	%xmm0, -96(%rbx,%rdx,4)
	movdqu	%xmm0, -80(%rbx,%rdx,4)
	movdqu	%xmm0, -64(%rbx,%rdx,4)
	movdqu	%xmm0, -48(%rbx,%rdx,4)
	movdqu	%xmm0, -32(%rbx,%rdx,4)
	movdqu	%xmm0, -16(%rbx,%rdx,4)
	movdqu	%xmm0, (%rbx,%rdx,4)
	addq	$32, %rdx
	addq	$-4, %rax
	jne	 .L12
.L11:
	testq	%r11, %r11
	je	 .L13
	addq	%rcx, %rdx
	leaq	(%rdi,%rdx,4), %rax
	addq	$16, %rax
	shlq	$5, %r11
	xorl	%edx, %edx
	nop
.L14:
	movdqu	%xmm0, -16(%rax,%rdx)
	movdqu	%xmm0, (%rax,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r11
	jne	 .L14
.L13:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rcx
	nopl	(%rax)
.L9:
	movl	%r10d, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rsi
	jne	 .L9
.L0:
	popq	%rbx
	retq