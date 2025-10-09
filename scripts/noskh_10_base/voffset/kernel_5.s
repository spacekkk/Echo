voffset:
	.cfi_startproc
	pushq	%rbx
	testq	%rsi, %rsi
	je	 .L0
	cmpq	$8, %rsi
	jb	 .L1
	movq	%rsi, %rax
	andq	$-8, %rax
	je	 .L1
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$7, %rax
	jne	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L1:
	xorl	%eax, %eax
.L9:
	cmpq	%rsi, %rax
	jae	 .L0
	movq	%rsi, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L5
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%ecx, %ecx
	nopl	(%rax)
.L6:
	movdqu	-48(%rbx,%rcx,4), %xmm1
	movdqu	-32(%rbx,%rcx,4), %xmm2
	movdqu	-16(%rbx,%rcx,4), %xmm3
	movdqu	(%rbx,%rcx,4), %xmm4
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, -48(%rbx,%rcx,4)
	movdqu	%xmm2, -32(%rbx,%rcx,4)
	paddd	%xmm0, %xmm3
	paddd	%xmm0, %xmm4
	movdqu	%xmm3, -16(%rbx,%rcx,4)
	movdqu	%xmm4, (%rbx,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r11
	jne	 .L6
	testb	$1, %r10b
	je	 .L7
.L10:
	addq	%rax, %rcx
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rcx,4)
	movdqu	%xmm2, 16(%rdi,%rcx,4)
.L7:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopw	(%rax,%rax)
.L4:
	addl	%edx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %rsi
	jne	 .L4
.L0:
	popq	%rbx
	retq
.L2:
	movq	%r8, %rcx
	andq	$-2, %rcx
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%eax, %eax
.L8:
	movdqu	(%rdi,%rax,4), %xmm1
	movdqu	16(%rdi,%rax,4), %xmm2
	movdqu	32(%rdi,%rax,4), %xmm3
	movdqu	48(%rdi,%rax,4), %xmm4
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	paddd	%xmm0, %xmm2
	movdqu	%xmm2, 16(%rdi,%rax,4)
	paddd	%xmm0, %xmm3
	movdqu	%xmm3, 32(%rdi,%rax,4)
	paddd	%xmm0, %xmm4
	movdqu	%xmm4, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %rcx
	jne	 .L8
.L3:
	testb	$1, %r8b
	je	 .L9
	leaq	(,%rax,4), %rcx
	movdqu	(%rdi,%rax,4), %xmm0
	movd	%edx, %xmm1
	pshufd	$0, %xmm1, %xmm1
	paddd	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rcx)
	addq	$8, %rax
	jmp	 .L9
.L5:
	xorl	%ecx, %ecx
	testb	$1, %r10b
	jne	 .L10
	jmp	 .L7