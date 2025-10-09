vneg:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	xorl	%r8d, %r8d
	cmpl	$8, %esi
	cmovael	%eax, %r8d
	testl	%r8d, %r8d
	je	 .L1
	movl	%esi, %ecx
	movl	%r8d, %r9d
	xorl	%eax, %eax
	jmp	 .L2
	nopl	(%rax)
.L3:
	addq	$8, %rax
	cmpq	%r9, %rax
	jae	 .L1
.L2:
	cmpq	%rcx, %rax
	jae	 .L3
	negl	(%rdi,%rax,4)
	leaq	1(%rax), %rdx
	cmpq	%rcx, %rdx
	jae	 .L3
	negl	4(%rdi,%rax,4)
	leaq	2(%rax), %rdx
	cmpq	%rcx, %rdx
	jae	 .L3
	negl	8(%rdi,%rax,4)
	leaq	3(%rax), %rdx
	cmpq	%rcx, %rdx
	jae	 .L3
	negl	12(%rdi,%rax,4)
	leaq	4(%rax), %rdx
	cmpq	%rcx, %rdx
	jae	 .L3
	negl	16(%rdi,%rax,4)
	leaq	5(%rax), %rdx
	cmpq	%rcx, %rdx
	jae	 .L3
	negl	20(%rdi,%rax,4)
	leaq	6(%rax), %rdx
	cmpq	%rcx, %rdx
	jae	 .L3
	negl	24(%rdi,%rax,4)
	leaq	7(%rax), %rdx
	cmpq	%rcx, %rdx
	jae	 .L3
	negl	28(%rdi,%rax,4)
	jmp	 .L3
.L1:
	cmpl	%esi, %r8d
	jge	 .L0
	movslq	%r8d, %rax
	movslq	%esi, %r11
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$8, %r10
	jb	 .L4
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L5
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%esi, %esi
	nopl	(%rax)
.L6:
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
	jne	 .L6
	testb	$1, %r9b
	je	 .L7
.L8:
	addq	%rax, %rsi
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	pxor	%xmm2, %xmm2
	pxor	%xmm3, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm1, %xmm2
	movdqu	%xmm3, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
.L7:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
	nop
.L4:
	negl	(%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L4
.L0:
	retq
.L5:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L8
	jmp	 .L7