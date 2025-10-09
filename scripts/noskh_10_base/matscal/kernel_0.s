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
	movl	%edx, %r13d
	movl	%esi, %r8d
	movl	%r13d, %r14d
	andl	$-8, %r14d
	leaq	-8(%r14), %r9
	movq	%r9, %r10
	shrq	$3, %r10
	addq	$1, %r10
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	48(%rdi), %rbx
	leaq	(,%r13,4), %r15
	xorl	%r12d, %r12d
	pshufd	$245, %xmm0, %xmm1
	movq	%rdi, %rsi
	jmp	 .L1
	nop
.L7:
	addq	$1, %r12
	addq	%r15, %rbx
	addq	%r15, %rsi
	cmpq	%r8, %r12
	je	 .L0
.L1:
	cmpl	$8, %edx
	jae	 .L2
	xorl	%eax, %eax
	jmp	 .L3
	nop
.L2:
	testq	%r9, %r9
	je	 .L4
	movq	%r11, %rbp
	xorl	%eax, %eax
	nop
.L5:
	movdqu	-48(%rbx,%rax,4), %xmm3
	movdqu	-32(%rbx,%rax,4), %xmm4
	movdqu	-16(%rbx,%rax,4), %xmm5
	movdqu	(%rbx,%rax,4), %xmm2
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
	movdqu	%xmm3, -48(%rbx,%rax,4)
	movdqu	%xmm4, -32(%rbx,%rax,4)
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
	movdqu	%xmm4, -16(%rbx,%rax,4)
	movdqu	%xmm2, (%rbx,%rax,4)
	addq	$16, %rax
	addq	$-2, %rbp
	jne	 .L5
	testb	$1, %r10b
	je	 .L6
.L8:
	movq	%r12, %rbp
	imulq	%r13, %rbp
	leaq	(%rdi,%rbp,4), %rbp
	movdqu	(%rbp,%rax,4), %xmm2
	movdqu	16(%rbp,%rax,4), %xmm3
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
	movdqu	%xmm2, (%rbp,%rax,4)
	movdqu	%xmm3, 16(%rbp,%rax,4)
.L6:
	movq	%r14, %rax
	cmpq	%r13, %r14
	je	 .L7
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movl	(%rsi,%rax,4), %ebp
	imull	%ecx, %ebp
	movl	%ebp, (%rsi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r13
	jne	 .L3
	jmp	 .L7
.L4:
	xorl	%eax, %eax
	testb	$1, %r10b
	jne	 .L8
	jmp	 .L6
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq