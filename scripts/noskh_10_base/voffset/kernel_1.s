voffset:
	.cfi_startproc
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L2
	movl	%eax, %eax
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$7, %rax
	jne	 .L3
	xorl	%ecx, %ecx
	jmp	 .L4
.L3:
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%ecx, %ecx
	nopl	(%rax)
.L5:
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	movdqu	32(%rdi,%rcx,4), %xmm3
	movdqu	48(%rdi,%rcx,4), %xmm4
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx,4)
	paddd	%xmm0, %xmm2
	movdqu	%xmm2, 16(%rdi,%rcx,4)
	paddd	%xmm0, %xmm3
	movdqu	%xmm3, 32(%rdi,%rcx,4)
	paddd	%xmm0, %xmm4
	movdqu	%xmm4, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rax
	jne	 .L5
.L4:
	testb	$1, %r8b
	je	 .L2
	leaq	(,%rcx,4), %rax
	movdqu	(%rdi,%rcx,4), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx,4)
	orq	$16, %rax
	movdqu	(%rdi,%rax), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax)
.L2:
	movl	%esi, %eax
	andl	$7, %eax
	je	 .L0
.L1:
	movslq	%esi, %r11
	subl	%eax, %esi
	movslq	%esi, %rcx
	leaq	1(%rcx), %r9
	cmpq	%r11, %r9
	cmovleq	%r11, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L6
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L7
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rcx,4), %rbx
	addq	$48, %rbx
	xorl	%esi, %esi
	nopw	(%rax,%rax)
.L8:
	movdqu	-48(%rbx,%rsi,4), %xmm1
	movdqu	-32(%rbx,%rsi,4), %xmm2
	movdqu	-16(%rbx,%rsi,4), %xmm3
	movdqu	(%rbx,%rsi,4), %xmm4
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, -48(%rbx,%rsi,4)
	movdqu	%xmm2, -32(%rbx,%rsi,4)
	paddd	%xmm0, %xmm3
	paddd	%xmm0, %xmm4
	movdqu	%xmm3, -16(%rbx,%rsi,4)
	movdqu	%xmm4, (%rbx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rax
	jne	 .L8
	testb	$1, %r10b
	je	 .L9
.L10:
	addq	%rcx, %rsi
	movdqu	(%rdi,%rsi,4), %xmm1
	movdqu	16(%rdi,%rsi,4), %xmm2
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
.L9:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rcx
	nopw	(%rax,%rax)
.L6:
	addl	%edx, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%r11, %rcx
	jl	 .L6
.L0:
	popq	%rbx
	retq
.L7:
	xorl	%esi, %esi
	testb	$1, %r10b
	jne	 .L10
	jmp	 .L9