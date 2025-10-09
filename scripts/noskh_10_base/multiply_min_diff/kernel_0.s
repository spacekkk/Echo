multiply_min_diff:
	.cfi_startproc
	testq	%rcx, %rcx
	je	 .L0
	movq	%rcx, %r8
	movl	$10000, %r10d
	andq	$-8, %r8
	je	 .L1
	xorl	%eax, %eax
	nop
.L2:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rax,4), %xmm2
	leaq	8(%rax), %r9
	psubd	%xmm2, %xmm1
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	pshufd	$238, %xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm0
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	cmpl	%r10d, %eax
	cmovll	%eax, %r10d
	movq	%r9, %rax
	cmpq	%r8, %r9
	jb	 .L2
.L1:
	cmpq	%rcx, %r8
	jae	 .L3
	movq	%r8, %rax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movl	(%rdi,%rax,4), %r9d
	subl	(%rsi,%rax,4), %r9d
	cmpl	%r10d, %r9d
	cmovgel	%r10d, %r9d
	addq	$1, %rax
	movl	%r9d, %r10d
	cmpq	%rcx, %rax
	jb	 .L4
	cmpq	$8, %rcx
	jae	 .L5
	jmp	 .L6
.L3:
	movl	%r10d, %r9d
	cmpq	$8, %rcx
	jb	 .L6
.L5:
	leaq	(%rdi,%rcx,4), %rax
	cmpq	%rdx, %rax
	jbe	 .L7
	leaq	(%rdx,%rcx,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L7
.L6:
	xorl	%r8d, %r8d
.L14:
	movq	%r8, %r10
	notq	%r10
	addq	%rcx, %r10
	movq	%rcx, %rsi
	andq	$3, %rsi
	je	 .L8
	nopw	(%rax,%rax)
.L9:
	movl	(%rdi,%r8,4), %eax
	subl	%r9d, %eax
	movl	%eax, (%rdx,%r8,4)
	addq	$1, %r8
	addq	$-1, %rsi
	jne	 .L9
.L8:
	cmpq	$3, %r10
	jb	 .L0
	nop
.L10:
	movl	(%rdi,%r8,4), %eax
	subl	%r9d, %eax
	movl	%eax, (%rdx,%r8,4)
	movl	4(%rdi,%r8,4), %eax
	subl	%r9d, %eax
	movl	%eax, 4(%rdx,%r8,4)
	movl	8(%rdi,%r8,4), %eax
	subl	%r9d, %eax
	movl	%eax, 8(%rdx,%r8,4)
	movl	12(%rdi,%r8,4), %eax
	subl	%r9d, %eax
	movl	%eax, 12(%rdx,%r8,4)
	addq	$4, %r8
	cmpq	%r8, %rcx
	jne	 .L10
	jmp	 .L0
.L7:
	movd	%r9d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L11
	movq	%r10, %rsi
	andq	$-2, %rsi
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L12:
	movdqu	(%rdi,%rax,4), %xmm1
	movdqu	16(%rdi,%rax,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdx,%rax,4)
	movdqu	%xmm2, 16(%rdx,%rax,4)
	movdqu	32(%rdi,%rax,4), %xmm1
	movdqu	48(%rdi,%rax,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, 32(%rdx,%rax,4)
	movdqu	%xmm2, 48(%rdx,%rax,4)
	addq	$16, %rax
	addq	$-2, %rsi
	jne	 .L12
	testb	$1, %r10b
	je	 .L13
.L15:
	movdqu	(%rdi,%rax,4), %xmm1
	movdqu	16(%rdi,%rax,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdx,%rax,4)
	movdqu	%xmm2, 16(%rdx,%rax,4)
.L13:
	cmpq	%rcx, %r8
	jne	 .L14
.L0:
	retq
.L11:
	xorl	%eax, %eax
	testb	$1, %r10b
	jne	 .L15
	jmp	 .L13