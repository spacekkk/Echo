replace_last:
	.cfi_startproc
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	leal	-1(%rsi), %eax
	movl	(%rdi,%rax,4), %r10d
	movl	%esi, %r8d
	andl	$-8, %r8d
	cmpl	$8, %esi
	jb	 .L1
	testl	%r8d, %r8d
	je	 .L2
	movl	%r8d, %ecx
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addq	$-1, %rcx
	movq	%rcx, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %edx
	andl	$3, %edx
	cmpq	$24, %rcx
	jae	 .L3
	xorl	%ecx, %ecx
	jmp	 .L4
.L2:
	xorl	%r8d, %r8d
	jmp	 .L1
.L3:
	andq	$-4, %rax
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L5:
	movdqu	%xmm0, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
	movdqu	%xmm0, 32(%rdi,%rcx,4)
	movdqu	%xmm0, 48(%rdi,%rcx,4)
	movdqu	%xmm0, 64(%rdi,%rcx,4)
	movdqu	%xmm0, 80(%rdi,%rcx,4)
	movdqu	%xmm0, 96(%rdi,%rcx,4)
	movdqu	%xmm0, 112(%rdi,%rcx,4)
	addq	$32, %rcx
	addq	$-4, %rax
	jne	 .L5
.L4:
	testq	%rdx, %rdx
	je	 .L1
	nop
.L6:
	leaq	(,%rcx,4), %rax
	movdqu	%xmm0, (%rdi,%rcx,4)
	orq	$16, %rax
	movdqu	%xmm0, (%rdi,%rax)
	addq	$8, %rcx
	addq	$-1, %rdx
	jne	 .L6
.L1:
	cmpl	%esi, %r8d
	jge	 .L0
	movslq	%r8d, %rcx
	movslq	%esi, %rdx
	movq	%rdx, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L7
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	movl	%esi, %r11d
	andl	$3, %r11d
	cmpq	$24, %rax
	jae	 .L8
	xorl	%eax, %eax
	jmp	 .L9
.L8:
	andq	$-4, %rsi
	leaq	(%rdi,%rcx,4), %rbx
	addq	$112, %rbx
	xorl	%eax, %eax
	nop
.L10:
	movdqu	%xmm0, -112(%rbx,%rax,4)
	movdqu	%xmm0, -96(%rbx,%rax,4)
	movdqu	%xmm0, -80(%rbx,%rax,4)
	movdqu	%xmm0, -64(%rbx,%rax,4)
	movdqu	%xmm0, -48(%rbx,%rax,4)
	movdqu	%xmm0, -32(%rbx,%rax,4)
	movdqu	%xmm0, -16(%rbx,%rax,4)
	movdqu	%xmm0, (%rbx,%rax,4)
	addq	$32, %rax
	addq	$-4, %rsi
	jne	 .L10
.L9:
	testq	%r11, %r11
	je	 .L11
	addq	%rcx, %rax
	leaq	(%rdi,%rax,4), %rax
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