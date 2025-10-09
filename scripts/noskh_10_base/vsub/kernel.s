vsub:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	cmpl	$8, %ecx
	jae	 .L1
	xorl	%ecx, %ecx
.L5:
	movq	%rcx, %r9
	notq	%r9
	addq	%r8, %r9
	movq	%r8, %r10
	andq	$3, %r10
	je	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movl	(%rdi,%rcx,4), %eax
	subl	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdx,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %r10
	jne	 .L3
.L2:
	cmpq	$3, %r9
	jb	 .L0
	nopl	(%rax)
.L4:
	movl	(%rdi,%rcx,4), %eax
	subl	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdx,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	subl	4(%rsi,%rcx,4), %eax
	movl	%eax, 4(%rdx,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	subl	8(%rsi,%rcx,4), %eax
	movl	%eax, 8(%rdx,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	subl	12(%rsi,%rcx,4), %eax
	movl	%eax, 12(%rdx,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r8
	jne	 .L4
	jmp	 .L0
.L1:
	leaq	(%rdx,%r8,4), %rcx
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rdx, %rax
	seta	%r10b
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rcx
	seta	%r11b
	cmpq	%rdx, %rax
	seta	%al
	cmpq	%rsi, %rcx
	seta	%r9b
	xorl	%ecx, %ecx
	testb	%r11b, %r10b
	jne	 .L5
	andb	%r9b, %al
	jne	 .L5
	movl	%r8d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L6
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%eax, %eax
	nopl	(%rax)
.L7:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%rax,4)
	movdqu	%xmm1, 16(%rdx,%rax,4)
	movdqu	32(%rdi,%rax,4), %xmm0
	movdqu	48(%rdi,%rax,4), %xmm1
	movdqu	32(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	48(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, 32(%rdx,%rax,4)
	movdqu	%xmm1, 48(%rdx,%rax,4)
	addq	$16, %rax
	addq	$-2, %r10
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L9:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%rax,4)
	movdqu	%xmm1, 16(%rdx,%rax,4)
.L8:
	cmpq	%r8, %rcx
	jne	 .L5
.L0:
	retq
.L6:
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L9
	jmp	 .L8