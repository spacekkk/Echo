muleq_sca:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %eax
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %eax
	andl	$-8, %eax
	je	 .L2
	movl	%eax, %eax
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$7, %rax
	jne	 .L3
	xorl	%eax, %eax
	jmp	 .L4
.L3:
	movq	%r8, %rcx
	andq	$-2, %rcx
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%eax, %eax
	pshufd	$245, %xmm0, %xmm1
nopw	%cs:(%rax,%rax)
	nop
.L5:
	movdqu	(%rdi,%rax,4), %xmm3
	movdqu	16(%rdi,%rax,4), %xmm4
	movdqu	32(%rdi,%rax,4), %xmm5
	movdqu	48(%rdi,%rax,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	movdqu	%xmm3, (%rdi,%rax,4)
	pshufd	$245, %xmm4, %xmm3
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqu	%xmm4, 16(%rdi,%rax,4)
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqu	%xmm4, 32(%rdi,%rax,4)
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm2, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %rcx
	jne	 .L5
.L4:
	testb	$1, %r8b
	je	 .L2
	leaq	(,%rax,4), %rcx
	movdqu	(%rdi,%rax,4), %xmm0
	movd	%esi, %xmm1
	pshufd	$0, %xmm1, %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm2, %xmm0
	movdqu	%xmm0, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm0
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rcx)
.L2:
	movl	%edx, %eax
	andl	$7, %eax
	je	 .L0
.L1:
	movslq	%edx, %r11
	subl	%eax, %edx
	movslq	%edx, %rcx
	leaq	1(%rcx), %r9
	cmpq	%r11, %r9
	cmovleq	%r11, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L6
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	pshufd	$245, %xmm0, %xmm1
	testq	%rax, %rax
	je	 .L7
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rcx,4), %rbx
	addq	$48, %rbx
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
.L8:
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
	addq	$-2, %rax
	jne	 .L8
	testb	$1, %r10b
	je	 .L9
.L10:
	addq	%rcx, %rdx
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
.L9:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rcx
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movl	(%rdi,%rcx,4), %eax
	imull	%esi, %eax
	movl	%eax, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%r11, %rcx
	jl	 .L6
.L0:
	popq	%rbx
	retq
.L7:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L10
	jmp	 .L9