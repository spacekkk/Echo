muleq_sca:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%r8d, %r8d
	cmpl	$8, %edx
	jb	 .L1
	movabsq	$-4294967296, %r10
	movl	%edx, %r8d
	andl	$-8, %r8d
	movl	%edx, %r9d
	shrl	$3, %r9d
	movslq	%esi, %r11
	leaq	16(%rdi), %rbx
	xorl	%r15d, %r15d
	nopl	(%rax)
.L2:
	movq	-16(%rbx), %r12
	movq	-8(%rbx), %r14
	movl	%r12d, %ecx
	imulq	%r11, %rcx
	movl	%r14d, %eax
	andq	%r10, %r14
	orq	%rcx, %r14
	movq	%r14, -16(%rbx)
	imulq	%r11, %rax
	orq	%rax, %r12
	movq	(%rbx), %r14
	movl	%eax, %eax
	imulq	%r11, %rax
	movl	%r14d, %ecx
	andq	%r10, %r14
	orq	%rax, %r14
	movq	%r14, -8(%rbx)
	andq	%r10, %r12
	imulq	%r11, %rcx
	orq	%r12, %rcx
	movq	%rcx, (%rbx)
	addq	$2, %r15
	addq	$32, %rbx
	cmpq	%r9, %r15
	jb	 .L2
.L1:
	cmpl	%edx, %r8d
	jge	 .L0
	movslq	%r8d, %rax
	movslq	%edx, %r11
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L3
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	pshufd	$245, %xmm0, %xmm1
	testq	%rcx, %rcx
	je	 .L4
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%edx, %edx
.L5:
	movdqu	-48(%rbx,%rdx,4), %xmm3
	movdqu	-32(%rbx,%rdx,4), %xmm4
	movdqu	-16(%rbx,%rdx,4), %xmm5
	movdqu	(%rbx,%rdx,4), %xmm2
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
	movdqu	%xmm3, -48(%rbx,%rdx,4)
	movdqu	%xmm4, -32(%rbx,%rdx,4)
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
	movdqu	%xmm4, -16(%rbx,%rdx,4)
	movdqu	%xmm2, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L5
	testb	$1, %r10b
	je	 .L6
.L7:
	addq	%rax, %rdx
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
.L6:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movl	(%rdi,%rax,4), %ecx
	imull	%esi, %ecx
	movl	%ecx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L3
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.L4:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L7
	jmp	 .L6