matmul_sca:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movl	%r8d, -68(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$0, -68(%rsp)
	jle	 .L0
	movl	-68(%rsp), %r13d
	movl	%ecx, %r14d
	movl	%r13d, %eax
	andl	$-8, %eax
	movq	%rax, -16(%rsp)
	addq	$-8, %rax
	movq	%rax, -24(%rsp)
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	movd	%r9d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rcx, %rax
	movq	%rcx, -32(%rsp)
	andq	$-2, %rcx
	movq	%rcx, -40(%rsp)
	movl	%r13d, %eax
	andl	$3, %eax
	movq	%rax, -8(%rsp)
	leaq	48(%rdx), %rsi
	leaq	(,%r13,4), %r8
	leaq	48(%rdi), %rbx
	xorl	%r15d, %r15d
	pshufd	$245, %xmm0, %xmm1
	movq	%rdi, %r12
	movq	%rdx, %r10
	movq	%rdx, -48(%rsp)
	movq	%rdi, -56(%rsp)
	movq	%r14, -64(%rsp)
	jmp	 .L1
	nop
.L8:
	addq	$1, %r15
	addq	%r8, %rsi
	addq	%r8, %rbx
	addq	%r8, %r10
	addq	%r8, %r12
	cmpq	%r14, %r15
	movq	-48(%rsp), %rdx
	movq	-56(%rsp), %rdi
	je	 .L0
.L1:
	cmpl	$8, -68(%rsp)
	jae	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	movq	%r15, %r14
	imulq	%r13, %r14
	leaq	(%r14,%r13), %rax
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rdx,%r14,4), %rbp
	cmpq	%rcx, %rbp
	jae	 .L4
	leaq	(%rdi,%r14,4), %rcx
	leaq	(%rdx,%rax,4), %rax
	cmpq	%rax, %rcx
	jae	 .L4
	xorl	%ecx, %ecx
	movq	-64(%rsp), %r14
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	cmpq	$0, -24(%rsp)
	je	 .L5
	movq	-40(%rsp), %rcx
	xorl	%r11d, %r11d
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movdqu	-48(%rbx,%r11,4), %xmm2
	movdqu	-32(%rbx,%r11,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, -48(%rsi,%r11,4)
	movdqu	%xmm3, -32(%rsi,%r11,4)
	movdqu	-16(%rbx,%r11,4), %xmm2
	movdqu	(%rbx,%r11,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, -16(%rsi,%r11,4)
	movdqu	%xmm3, (%rsi,%r11,4)
	addq	$16, %r11
	addq	$-2, %rcx
	jne	 .L6
	testb	$1, -32(%rsp)
	je	 .L7
.L12:
	addq	%r14, %r11
	movq	-56(%rsp), %rax
	movdqu	(%rax,%r11,4), %xmm2
	movdqu	16(%rax,%r11,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movq	-48(%rsp), %rax
	movdqu	%xmm2, (%rax,%r11,4)
	movdqu	%xmm3, 16(%rax,%r11,4)
.L7:
	movq	-16(%rsp), %rax
	movq	%rax, %rcx
	cmpq	%r13, %rax
	movq	-64(%rsp), %r14
	je	 .L8
	nopw	(%rax,%rax)
.L3:
	movq	%rcx, %r11
	notq	%r11
	addq	%r13, %r11
	movq	-8(%rsp), %rax
	testq	%rax, %rax
	je	 .L9
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movl	(%r12,%rcx,4), %ebp
	imull	%r9d, %ebp
	movl	%ebp, (%r10,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rax
	jne	 .L10
.L9:
	cmpq	$3, %r11
	jb	 .L8
.L11:
	movl	(%r12,%rcx,4), %eax
	imull	%r9d, %eax
	movl	%eax, (%r10,%rcx,4)
	movl	4(%r12,%rcx,4), %eax
	imull	%r9d, %eax
	movl	%eax, 4(%r10,%rcx,4)
	movl	8(%r12,%rcx,4), %eax
	imull	%r9d, %eax
	movl	%eax, 8(%r10,%rcx,4)
	movl	12(%r12,%rcx,4), %eax
	imull	%r9d, %eax
	movl	%eax, 12(%r10,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r13
	jne	 .L11
	jmp	 .L8
.L5:
	xorl	%r11d, %r11d
	testb	$1, -32(%rsp)
	jne	 .L12
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq