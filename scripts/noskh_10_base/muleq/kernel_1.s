muleq:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testq	%rdx, %rdx
	jle	 .L0
	movq	%rdx, %r8
	xorl	%eax, %eax
	subq	$8, %r8
	jb	 .L1
	nopw	(%rax,%rax)
.L2:
	movl	(%rdi,%rax,4), %ebx
	imull	(%rsi,%rax,4), %ebx
	movl	4(%rdi,%rax,4), %ecx
	movl	%ebx, (%rdi,%rax,4)
	imull	4(%rsi,%rax,4), %ecx
	movl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rdi,%rax,4), %ecx
	imull	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rdi,%rax,4), %ecx
	imull	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdi,%rax,4)
	movl	16(%rdi,%rax,4), %ecx
	imull	16(%rsi,%rax,4), %ecx
	movl	%ecx, 16(%rdi,%rax,4)
	movl	20(%rdi,%rax,4), %ecx
	imull	20(%rsi,%rax,4), %ecx
	movl	%ecx, 20(%rdi,%rax,4)
	movl	24(%rdi,%rax,4), %ecx
	imull	24(%rsi,%rax,4), %ecx
	movl	%ecx, 24(%rdi,%rax,4)
	movl	28(%rdi,%rax,4), %ecx
	imull	28(%rsi,%rax,4), %ecx
	movl	%ecx, 28(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%r8, %rax
	jle	 .L2
.L1:
	cmpq	%rdx, %rax
	jge	 .L0
	movq	%rdx, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L3
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%rdx,4), %rbx
	cmpq	%rbx, %rcx
	jae	 .L4
	leaq	(%rdi,%rdx,4), %rcx
	leaq	(%rsi,%rax,4), %rbx
	cmpq	%rcx, %rbx
	jb	 .L3
.L4:
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L5
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r14
	addq	$48, %r14
	xorl	%ecx, %ecx
	nopl	(%rax)
.L6:
	movdqu	-48(%r14,%rcx,4), %xmm1
	movdqu	-32(%r14,%rcx,4), %xmm2
	movdqu	-48(%rbx,%rcx,4), %xmm3
	movdqu	-32(%rbx,%rcx,4), %xmm4
	movdqu	-16(%rbx,%rcx,4), %xmm5
	movdqu	(%rbx,%rcx,4), %xmm0
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm3
	pshufd	$245, %xmm4, %xmm1
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm4
	movdqu	%xmm3, -48(%rbx,%rcx,4)
	movdqu	%xmm4, -32(%rbx,%rcx,4)
	movdqu	-16(%r14,%rcx,4), %xmm1
	movdqu	(%r14,%rcx,4), %xmm2
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm1, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm4, -16(%rbx,%rcx,4)
	movdqu	%xmm0, (%rbx,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r11
	jne	 .L6
	testb	$1, %r10b
	je	 .L7
.L11:
	addq	%rax, %rcx
	movdqu	(%rsi,%rcx,4), %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm1
	movdqu	(%rdi,%rcx,4), %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm3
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
	movdqu	%xmm2, (%rdi,%rcx,4)
	movdqu	%xmm3, 16(%rdi,%rcx,4)
.L7:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L3:
	movl	%edx, %ebx
	subl	%eax, %ebx
	movq	%rax, %r8
	notq	%r8
	addq	%rdx, %r8
	andq	$3, %rbx
	je	 .L8
	nopl	(%rax)
.L9:
	movl	(%rdi,%rax,4), %ecx
	imull	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rbx
	jne	 .L9
.L8:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L10:
	movl	(%rdi,%rax,4), %ecx
	imull	(%rsi,%rax,4), %ecx
	movl	4(%rdi,%rax,4), %ebx
	movl	%ecx, (%rdi,%rax,4)
	imull	4(%rsi,%rax,4), %ebx
	movl	%ebx, 4(%rdi,%rax,4)
	movl	8(%rdi,%rax,4), %ecx
	imull	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rdi,%rax,4), %ecx
	imull	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %rdx
	jne	 .L10
.L0:
	popq	%rbx
	popq	%r14
	retq
.L5:
	xorl	%ecx, %ecx
	testb	$1, %r10b
	jne	 .L11
	jmp	 .L7