matscal:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	testl	%edx, %edx
	jle	 .L0
	imull	%edx, %esi
	testl	%esi, %esi
	jle	 .L0
	movslq	%esi, %rax
	leaq	(%rdi,%rax,4), %r8
	movl	%edx, %r10d
	andl	$-8, %edx
	leaq	(,%r10,4), %r11
	leaq	(%rdi,%r10,4), %r13
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%r12d, %r12d
	pshufd	$245, %xmm0, %xmm1
	movq	%r13, %r14
	movq	%r11, -8(%rsp)
	jmp	 .L1
	nopl	(%rax)
.L4:
	addq	$1, %r12
	addq	%r11, %r14
	cmpq	%r8, %rdi
	jae	 .L0
.L1:
	movq	%rdi, %rbx
	testq	%rdx, %rdx
	je	 .L2
	leaq	(%rdi,%rdx,4), %rax
	movq	%rdi, %rbx
	nop
.L3:
	movdqu	(%rbx), %xmm2
	movdqu	16(%rbx), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	movdqu	%xmm2, (%rbx)
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm3
	movdqu	%xmm3, 16(%rbx)
	addq	$32, %rbx
	cmpq	%rax, %rbx
	jb	 .L3
.L2:
	leaq	(%rdi,%r10,4), %rdi
	cmpq	%rdi, %rbx
	jae	 .L4
	movq	%r11, %rax
	imulq	%r12, %rax
	addq	%r13, %rax
	leaq	4(%rbx), %rbp
	cmpq	%rbp, %rax
	cmovbeq	%rbp, %rax
	movq	%rbx, %rsi
	notq	%rsi
	addq	%rsi, %rax
	cmpq	$28, %rax
	jb	 .L5
	movq	%r10, %r11
	movq	%r8, %r10
	movq	%r13, %r8
	shrq	$2, %rax
	addq	$1, %rax
	movq	%rax, %r15
	andq	$-8, %r15
	leaq	-8(%r15), %r13
	movq	%r13, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%r13, %r13
	je	 .L6
	cmpq	%rbp, %r14
	cmovaq	%r14, %rbp
	addq	%rbp, %rsi
	shrq	$2, %rsi
	addq	$1, %rsi
	andq	$-8, %rsi
	addq	$-8, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	andq	$-2, %rsi
	xorl	%ebp, %ebp
	movq	%r8, %r13
	movq	%r10, %r8
	movq	%r11, %r10
	movq	-8(%rsp), %r11
	nopl	(%rax,%rax)
.L7:
	movdqu	(%rbx,%rbp,4), %xmm3
	movdqu	16(%rbx,%rbp,4), %xmm4
	movdqu	32(%rbx,%rbp,4), %xmm5
	movdqu	48(%rbx,%rbp,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	pshufd	$245, %xmm4, %xmm6
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm4
	movdqu	%xmm3, (%rbx,%rbp,4)
	movdqu	%xmm4, 16(%rbx,%rbp,4)
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm4, 32(%rbx,%rbp,4)
	movdqu	%xmm2, 48(%rbx,%rbp,4)
	addq	$16, %rbp
	addq	$-2, %rsi
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L9:
	movdqu	(%rbx,%rbp,4), %xmm2
	movdqu	16(%rbx,%rbp,4), %xmm3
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
	movdqu	%xmm2, (%rbx,%rbp,4)
	movdqu	%xmm3, 16(%rbx,%rbp,4)
.L8:
	cmpq	%r15, %rax
	je	 .L4
	leaq	(%rbx,%r15,4), %rbx
	nopw	(%rax,%rax)
.L5:
	movl	(%rbx), %eax
	imull	%ecx, %eax
	movl	%eax, (%rbx)
	addq	$4, %rbx
	cmpq	%rdi, %rbx
	jb	 .L5
	jmp	 .L4
.L6:
	xorl	%ebp, %ebp
	movq	%r8, %r13
	movq	%r10, %r8
	movq	%r11, %r10
	movq	-8(%rsp), %r11
	testb	$1, %r9b
	jne	 .L9
	jmp	 .L8
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq