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
	testl	%r8d, %r8d
	jle	 .L0
	movq	%rsi, %r13
	movl	%r8d, %r12d
	movl	%ecx, %eax
	movq	%rax, -16(%rsp)
	movl	%r12d, %eax
	andl	$-8, %eax
	movq	%rax, -48(%rsp)
	addq	$-8, %rax
	movq	%rax, -56(%rsp)
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	movd	%r9d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%rcx, %rax
	movq	%rcx, -64(%rsp)
	andq	$-2, %rcx
	movq	%rcx, -72(%rsp)
	movq	%r12, %rax
	negq	%rax
	movq	%rax, -40(%rsp)
	leaq	48(%rdi), %rcx
	leaq	(,%r12,4), %rax
	movq	%rax, -24(%rsp)
	leaq	48(%rdx), %rbp
	leaq	48(%rsi), %r14
	leaq	4(%rsi), %r11
	leaq	4(%rdx), %r15
	leaq	4(%rdi), %r10
	xorl	%esi, %esi
	pshufd	$245, %xmm0, %xmm1
	movl	%r8d, -108(%rsp)
	movq	%rdx, -88(%rsp)
	movq	%rdi, -96(%rsp)
	movq	%r13, -104(%rsp)
	jmp	 .L1
	nop
.L4:
	movq	-8(%rsp), %rsi
	addq	$1, %rsi
	movq	-24(%rsp), %rax
	addq	%rax, %rcx
	addq	%rax, %rbp
	addq	%rax, %r14
	addq	%rax, %r11
	addq	%rax, %r15
	addq	%rax, %r10
	cmpq	-16(%rsp), %rsi
	je	 .L0
.L1:
	movq	%rsi, %rbx
	imulq	%r12, %rbx
	cmpl	$8, %r8d
	movq	%rsi, -8(%rsp)
	movq	%rbx, -80(%rsp)
	jae	 .L2
	xorl	%eax, %eax
.L7:
	movq	%rax, %rbx
	testb	$1, %r12b
	je	 .L3
	movq	-80(%rsp), %rbx
	addq	%rax, %rbx
	movl	(%r13,%rbx,4), %esi
	imull	%r9d, %esi
	imull	(%rdx,%rbx,4), %esi
	movl	%esi, (%rdi,%rbx,4)
	movq	%rax, %rbx
	orq	$1, %rbx
.L3:
	notq	%rax
	cmpq	-40(%rsp), %rax
	je	 .L4
nopw	%cs:(%rax,%rax)
.L5:
	movl	-4(%r11,%rbx,4), %esi
	imull	%r9d, %esi
	imull	-4(%r15,%rbx,4), %esi
	movl	%esi, -4(%r10,%rbx,4)
	movl	(%r11,%rbx,4), %esi
	imull	%r9d, %esi
	imull	(%r15,%rbx,4), %esi
	movl	%esi, (%r10,%rbx,4)
	addq	$2, %rbx
	cmpq	%rbx, %r12
	jne	 .L5
	jmp	 .L4
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	leaq	(%rbx,%r12), %rax
	leaq	(%rdi,%rbx,4), %rsi
	leaq	(%rdi,%rax,4), %r8
	leaq	(%rdx,%rax,4), %rdi
	leaq	(%rdx,%rbx,4), %rdx
	movq	%rdx, -32(%rsp)
	leaq	(,%rax,4), %rdx
	addq	%r13, %rdx
	leaq	(%r13,%rbx,4), %r13
	cmpq	%rdx, %rsi
	setb	%dl
	cmpq	%r8, %r13
	setb	%r13b
	cmpq	%rdi, %rsi
	setb	%bl
	cmpq	%r8, -32(%rsp)
	setb	%dil
	testb	%r13b, %dl
	jne	 .L6
	movl	$0, %eax
	andb	%dil, %bl
	movl	-108(%rsp), %r8d
	movq	-88(%rsp), %rdx
	movq	-104(%rsp), %r13
	movq	-96(%rsp), %rdi
	jne	 .L7
	cmpq	$0, -56(%rsp)
	je	 .L8
	movq	-72(%rsp), %rax
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L9:
	movdqu	-48(%r14,%rbx,4), %xmm2
	movdqu	-32(%r14,%rbx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm1, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm5
	pmuludq	%xmm1, %xmm5
	pmuludq	%xmm0, %xmm3
	movdqu	-48(%rbp,%rbx,4), %xmm6
	movdqu	-32(%rbp,%rbx,4), %xmm7
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm6, %xmm6
	pmuludq	%xmm4, %xmm6
	pshufd	$232, %xmm6, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm7, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm7, %xmm4
	pmuludq	%xmm5, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, -48(%rcx,%rbx,4)
	movdqu	%xmm3, -32(%rcx,%rbx,4)
	movdqu	-16(%r14,%rbx,4), %xmm2
	movdqu	(%r14,%rbx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm1, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm5
	pmuludq	%xmm1, %xmm5
	pmuludq	%xmm0, %xmm3
	movdqu	-16(%rbp,%rbx,4), %xmm6
	movdqu	(%rbp,%rbx,4), %xmm7
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm6, %xmm6
	pmuludq	%xmm4, %xmm6
	pshufd	$232, %xmm6, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm7, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm7, %xmm4
	pmuludq	%xmm5, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, -16(%rcx,%rbx,4)
	movdqu	%xmm3, (%rcx,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rax
	jne	 .L9
	testb	$1, -64(%rsp)
	je	 .L10
.L11:
	addq	-80(%rsp), %rbx
	movdqu	(%r13,%rbx,4), %xmm2
	movdqu	16(%r13,%rbx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm1, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm5
	pmuludq	%xmm1, %xmm5
	pmuludq	%xmm0, %xmm3
	movdqu	(%rdx,%rbx,4), %xmm6
	movdqu	16(%rdx,%rbx,4), %xmm7
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm6, %xmm6
	pmuludq	%xmm4, %xmm6
	pshufd	$232, %xmm6, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm7, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm7, %xmm4
	pmuludq	%xmm5, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, (%rdi,%rbx,4)
	movdqu	%xmm3, 16(%rdi,%rbx,4)
.L10:
	movq	-48(%rsp), %rsi
	movq	%rsi, %rax
	cmpq	%r12, %rsi
	je	 .L4
	jmp	 .L7
.L6:
	xorl	%eax, %eax
	movl	-108(%rsp), %r8d
	movq	-88(%rsp), %rdx
	movq	-104(%rsp), %r13
	movq	-96(%rsp), %rdi
	jmp	 .L7
.L8:
	xorl	%ebx, %ebx
	testb	$1, -64(%rsp)
	jne	 .L11
	jmp	 .L10
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq