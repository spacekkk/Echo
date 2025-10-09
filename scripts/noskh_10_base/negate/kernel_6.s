negate:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L2
	movl	%eax, %eax
	addq	$-1, %rax
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	cmpq	$7, %rax
	jne	 .L3
	xorl	%eax, %eax
	jmp	 .L4
.L1:
	negl	(%rdi)
	cmpl	$1, %esi
	je	 .L0
	negl	4(%rdi)
	cmpl	$2, %esi
	je	 .L0
	negl	8(%rdi)
	cmpl	$3, %esi
	je	 .L0
	negl	12(%rdi)
	cmpl	$4, %esi
	je	 .L0
	negl	16(%rdi)
	cmpl	$5, %esi
	je	 .L0
	negl	20(%rdi)
	cmpl	$6, %esi
	je	 .L0
	negl	24(%rdi)
	jmp	 .L0
.L2:
	xorl	%eax, %eax
	jmp	 .L5
.L3:
	movq	%rcx, %rdx
	andq	$-2, %rdx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L6:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	32(%rdi,%rax,4), %xmm2
	movdqu	48(%rdi,%rax,4), %xmm3
	pxor	%xmm4, %xmm4
	psubd	%xmm0, %xmm4
	movdqu	%xmm4, (%rdi,%rax,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, 16(%rdi,%rax,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm2, %xmm0
	movdqu	%xmm0, 32(%rdi,%rax,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm3, %xmm0
	movdqu	%xmm0, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %rdx
	jne	 .L6
.L4:
	testb	$1, %cl
	je	 .L5
	leaq	(,%rax,4), %rcx
	movdqu	(%rdi,%rax,4), %xmm0
	pxor	%xmm1, %xmm1
	pxor	%xmm2, %xmm2
	psubd	%xmm0, %xmm2
	movdqu	%xmm2, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx)
	addq	$8, %rax
.L5:
	cmpl	%esi, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%esi, %r11d
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$8, %r10
	jb	 .L7
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L8
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%esi, %esi
	nop
.L9:
	movdqu	-48(%rcx,%rsi,4), %xmm0
	movdqu	-32(%rcx,%rsi,4), %xmm1
	movdqu	-16(%rcx,%rsi,4), %xmm2
	movdqu	(%rcx,%rsi,4), %xmm3
	pxor	%xmm4, %xmm4
	psubd	%xmm0, %xmm4
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm4, -48(%rcx,%rsi,4)
	movdqu	%xmm0, -32(%rcx,%rsi,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm2, %xmm0
	pxor	%xmm1, %xmm1
	psubd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%rcx,%rsi,4)
	movdqu	%xmm1, (%rcx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L9
	testb	$1, %r9b
	je	 .L10
.L11:
	addq	%rax, %rsi
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	pxor	%xmm2, %xmm2
	pxor	%xmm3, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm1, %xmm2
	movdqu	%xmm3, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
.L10:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
	nop
.L7:
	negl	(%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L7
.L0:
	retq
.L8:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L11
	jmp	 .L10