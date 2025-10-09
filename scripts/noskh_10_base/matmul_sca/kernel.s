matmul_sca:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%r8d, %r15d
	testl	%r8d, %r8d
	jle	 .L0
	movl	%r15d, %r12d
	movl	%ecx, %eax
	movq	%rax, -8(%rsp)
	movl	%r12d, %eax
	andl	$-8, %eax
	movq	%rax, -16(%rsp)
	addq	$-8, %rax
	movq	%rax, -24(%rsp)
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rcx, %rax
	movq	%rcx, -32(%rsp)
	andq	$-2, %rcx
	movq	%rcx, -40(%rsp)
	movl	%r12d, %ecx
	andl	$3, %ecx
	leaq	48(%rsi), %r14
	leaq	(,%r12,4), %r8
	leaq	48(%rdi), %rbx
	xorl	%r9d, %r9d
	pshufd	$245, %xmm0, %xmm1
	movq	%rdi, %r13
	movq	%rsi, %r10
	movq	%rcx, -48(%rsp)
	jmp	 .L1
	nopl	(%rax)
.L8:
	addq	$1, %r9
	addq	%r8, %r14
	addq	%r8, %rbx
	addq	%r8, %r10
	addq	%r8, %r13
	cmpq	-8(%rsp), %r9
	je	 .L0
.L1:
	cmpl	$8, %r15d
	jae	 .L2
	xorl	%ebp, %ebp
	jmp	 .L3
	nopl	(%rax,%rax)
.L2:
	movq	%r9, %rcx
	imulq	%r12, %rcx
	leaq	(%rcx,%r12), %rax
	leaq	(%rdi,%rax,4), %r11
	leaq	(%rsi,%rcx,4), %rbp
	cmpq	%r11, %rbp
	jae	 .L4
	leaq	(%rdi,%rcx,4), %rbp
	leaq	(%rsi,%rax,4), %rax
	cmpq	%rax, %rbp
	jae	 .L4
	xorl	%ebp, %ebp
	movq	-48(%rsp), %rcx
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movl	%r15d, %eax
	cmpq	$0, -24(%rsp)
	je	 .L5
	movq	-40(%rsp), %r15
	xorl	%r11d, %r11d
	nopw	(%rax,%rax)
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
	movdqu	%xmm2, -48(%r14,%r11,4)
	movdqu	%xmm3, -32(%r14,%r11,4)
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
	movdqu	%xmm2, -16(%r14,%r11,4)
	movdqu	%xmm3, (%r14,%r11,4)
	addq	$16, %r11
	addq	$-2, %r15
	jne	 .L6
	testb	$1, -32(%rsp)
	movl	%eax, %r15d
	je	 .L7
.L12:
	addq	%rcx, %r11
	movdqu	(%rdi,%r11,4), %xmm2
	movdqu	16(%rdi,%r11,4), %xmm3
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
	movdqu	%xmm2, (%rsi,%r11,4)
	movdqu	%xmm3, 16(%rsi,%r11,4)
.L7:
	movq	-16(%rsp), %rax
	movq	%rax, %rbp
	cmpq	%r12, %rax
	movq	-48(%rsp), %rcx
	je	 .L8
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movq	%rbp, %r11
	notq	%r11
	addq	%r12, %r11
	testq	%rcx, %rcx
	je	 .L9
	movq	%rcx, %rax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L10:
	movl	(%r13,%rbp,4), %ecx
	imull	%edx, %ecx
	movl	%ecx, (%r10,%rbp,4)
	addq	$1, %rbp
	addq	$-1, %rax
	jne	 .L10
.L9:
	cmpq	$3, %r11
	movq	-48(%rsp), %rcx
	jb	 .L8
nopw	%cs:(%rax,%rax)
	nop
.L11:
	movl	(%r13,%rbp,4), %eax
	imull	%edx, %eax
	movl	%eax, (%r10,%rbp,4)
	movl	4(%r13,%rbp,4), %eax
	imull	%edx, %eax
	movl	%eax, 4(%r10,%rbp,4)
	movl	8(%r13,%rbp,4), %eax
	imull	%edx, %eax
	movl	%eax, 8(%r10,%rbp,4)
	movl	12(%r13,%rbp,4), %eax
	imull	%edx, %eax
	movl	%eax, 12(%r10,%rbp,4)
	addq	$4, %rbp
	cmpq	%rbp, %r12
	jne	 .L11
	jmp	 .L8
.L5:
	xorl	%r11d, %r11d
	testb	$1, -32(%rsp)
	movl	%eax, %r15d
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