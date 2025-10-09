replace_last:
	.cfi_startproc
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	leal	-1(%rsi), %eax
	movl	(%rdi,%rax,4), %r10d
	cmpl	$8, %esi
	jae	 .L1
	movl	%r10d, (%rdi)
	cmpl	$1, %esi
	je	 .L0
	movl	%r10d, 4(%rdi)
	cmpl	$2, %esi
	je	 .L0
	movl	%r10d, 8(%rdi)
	cmpl	$3, %esi
	je	 .L0
	movl	%r10d, 12(%rdi)
	cmpl	$4, %esi
	je	 .L0
	movl	%r10d, 16(%rdi)
	cmpl	$5, %esi
	je	 .L0
	movl	%r10d, 20(%rdi)
	cmpl	$6, %esi
	je	 .L0
	movl	%r10d, 24(%rdi)
	popq	%rbx
	retq
.L1:
	movl	%esi, %r8d
	andl	$-8, %r8d
	movl	%r8d, %ecx
	je	 .L2
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rcx), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r9d
	andl	$7, %r9d
	cmpq	$56, %rax
	jae	 .L3
	xorl	%eax, %eax
	jmp	 .L4
.L3:
	andq	$-8, %rdx
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L5:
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
	addq	$-8, %rdx
	jne	 .L5
.L4:
	testq	%r9, %r9
	je	 .L2
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r9
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L6:
	movdqu	%xmm0, -16(%rax,%rdx)
	movdqu	%xmm0, (%rax,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r9
	jne	 .L6
.L2:
	cmpl	%esi, %r8d
	jge	 .L0
	movl	%esi, %edx
	movq	%rdx, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L7
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rsi
	movq	%rsi, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %r11d
	andl	$3, %r11d
	cmpq	$24, %rsi
	jae	 .L8
	xorl	%esi, %esi
	jmp	 .L9
.L8:
	movabsq	$4611686018427387896, %rsi
	orq	$4, %rsi
	andq	%rsi, %rax
	leaq	(%rdi,%rcx,4), %rbx
	addq	$112, %rbx
	xorl	%esi, %esi
	nopl	(%rax,%rax)
.L10:
	movdqu	%xmm0, -112(%rbx,%rsi,4)
	movdqu	%xmm0, -96(%rbx,%rsi,4)
	movdqu	%xmm0, -80(%rbx,%rsi,4)
	movdqu	%xmm0, -64(%rbx,%rsi,4)
	movdqu	%xmm0, -48(%rbx,%rsi,4)
	movdqu	%xmm0, -32(%rbx,%rsi,4)
	movdqu	%xmm0, -16(%rbx,%rsi,4)
	movdqu	%xmm0, (%rbx,%rsi,4)
	addq	$32, %rsi
	addq	$-4, %rax
	jne	 .L10
.L9:
	testq	%r11, %r11
	je	 .L11
	addq	%rcx, %rsi
	leaq	(%rdi,%rsi,4), %rax
	addq	$16, %rax
	shlq	$5, %r11
	xorl	%esi, %esi
	nop
.L12:
	movdqu	%xmm0, -16(%rax,%rsi)
	movdqu	%xmm0, (%rax,%rsi)
	addq	$32, %rsi
	cmpq	%rsi, %r11
	jne	 .L12
.L11:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rcx
	nopl	(%rax)
.L7:
	movl	%r10d, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rdx
	jne	 .L7
.L0:
	popq	%rbx
	retq