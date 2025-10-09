muleq:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %r8d
	xorl	%eax, %eax
	nopl	(%rax,%rax)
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
	jb	 .L2
	cmpl	%edx, %eax
	jl	 .L3
	jmp	 .L0
.L1:
	xorl	%eax, %eax
	cmpl	%edx, %eax
	jge	 .L0
.L3:
	movl	%eax, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r11,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L5
	leaq	(%rdi,%r11,4), %rcx
	leaq	(%rsi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jb	 .L4
.L5:
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L6
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r14
	addq	$48, %r14
	xorl	%edx, %edx
	nopl	(%rax)
.L7:
	movdqu	-48(%r14,%rdx,4), %xmm1
	movdqu	-32(%r14,%rdx,4), %xmm2
	movdqu	-48(%rbx,%rdx,4), %xmm3
	movdqu	-32(%rbx,%rdx,4), %xmm4
	movdqu	-16(%rbx,%rdx,4), %xmm5
	movdqu	(%rbx,%rdx,4), %xmm0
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
	movdqu	%xmm3, -48(%rbx,%rdx,4)
	movdqu	%xmm4, -32(%rbx,%rdx,4)
	movdqu	-16(%r14,%rdx,4), %xmm1
	movdqu	(%r14,%rdx,4), %xmm2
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
	movdqu	%xmm4, -16(%rbx,%rdx,4)
	movdqu	%xmm0, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L7
	testb	$1, %r10b
	je	 .L8
.L12:
	addq	%rax, %rdx
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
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
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm3, 16(%rdi,%rdx,4)
.L8:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L4:
	movl	%r11d, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r11, %rcx
	andq	$3, %rdx
	je	 .L9
	nopl	(%rax)
.L10:
	movl	(%rdi,%rax,4), %ebx
	imull	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L10
.L9:
	cmpq	$3, %rcx
	jb	 .L0
	nopw	(%rax,%rax)
.L11:
	movl	(%rdi,%rax,4), %ecx
	imull	(%rsi,%rax,4), %ecx
	movl	4(%rdi,%rax,4), %edx
	movl	%ecx, (%rdi,%rax,4)
	imull	4(%rsi,%rax,4), %edx
	movl	%edx, 4(%rdi,%rax,4)
	movl	8(%rdi,%rax,4), %ecx
	imull	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rdi,%rax,4), %ecx
	imull	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r11
	jne	 .L11
.L0:
	popq	%rbx
	popq	%r14
	retq
.L6:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L12
	jmp	 .L8