vmul:
	.cfi_startproc
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	cmpl	$8, %ecx
	jae	 .L1
	xorl	%ebx, %ebx
.L5:
	movq	%rbx, %r9
	notq	%r9
	addq	%r8, %r9
	movq	%r8, %rax
	andq	$3, %rax
	je	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movl	(%rsi,%rbx,4), %ecx
	imull	(%rdi,%rbx,4), %ecx
	movl	%ecx, (%rdx,%rbx,4)
	addq	$1, %rbx
	addq	$-1, %rax
	jne	 .L3
.L2:
	cmpq	$3, %r9
	jb	 .L0
	nop
.L4:
	movl	(%rsi,%rbx,4), %eax
	imull	(%rdi,%rbx,4), %eax
	movl	%eax, (%rdx,%rbx,4)
	movl	4(%rsi,%rbx,4), %eax
	imull	4(%rdi,%rbx,4), %eax
	movl	%eax, 4(%rdx,%rbx,4)
	movl	8(%rsi,%rbx,4), %eax
	imull	8(%rdi,%rbx,4), %eax
	movl	%eax, 8(%rdx,%rbx,4)
	movl	12(%rsi,%rbx,4), %eax
	imull	12(%rdi,%rbx,4), %eax
	movl	%eax, 12(%rdx,%rbx,4)
	addq	$4, %rbx
	cmpq	%rbx, %r8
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
	xorl	%ebx, %ebx
	testb	%r11b, %r10b
	jne	 .L5
	andb	%r9b, %al
	jne	 .L5
	movl	%r8d, %ebx
	andl	$-8, %ebx
	leaq	-8(%rbx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L6
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	movdqu	16(%rsi,%rax,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqu	%xmm2, (%rdx,%rax,4)
	movdqu	%xmm3, 16(%rdx,%rax,4)
	movdqu	32(%rdi,%rax,4), %xmm0
	movdqu	48(%rdi,%rax,4), %xmm1
	movdqu	32(%rsi,%rax,4), %xmm2
	movdqu	48(%rsi,%rax,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqu	%xmm2, 32(%rdx,%rax,4)
	movdqu	%xmm3, 48(%rdx,%rax,4)
	addq	$16, %rax
	addq	$-2, %r10
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L9:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	(%rsi,%rax,4), %xmm2
	movdqu	16(%rsi,%rax,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqu	%xmm2, (%rdx,%rax,4)
	movdqu	%xmm3, 16(%rdx,%rax,4)
.L8:
	cmpq	%r8, %rbx
	jne	 .L5
.L0:
	popq	%rbx
	retq
.L6:
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L9
	jmp	 .L8