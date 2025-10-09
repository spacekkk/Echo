muleq:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L1
	xorl	%eax, %eax
	cmpl	$8, %edx
	jl	 .L2
	leal	-8(%rdx), %r8d
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L3:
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
	jbe	 .L3
.L2:
	cmpl	%edx, %eax
	jge	 .L0
	cltq
	movslq	%edx, %r10
	movq	%r10, %r8
	subq	%rax, %r8
	cmpq	$8, %r8
	jb	 .L4
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r10,4), %rbx
	cmpq	%rbx, %rcx
	jae	 .L5
	leaq	(%rdi,%r10,4), %rcx
	leaq	(%rsi,%rax,4), %rbx
	cmpq	%rcx, %rbx
	jb	 .L4
.L5:
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rcx
	movq	%rcx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rcx, %rcx
	je	 .L6
	movq	%r11, %r14
	andq	$-2, %r14
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r15
	addq	$48, %r15
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	movdqu	-48(%r15,%rcx,4), %xmm1
	movdqu	-32(%r15,%rcx,4), %xmm2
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
	movdqu	-16(%r15,%rcx,4), %xmm1
	movdqu	(%r15,%rcx,4), %xmm2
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
	addq	$-2, %r14
	jne	 .L7
	jmp	 .L8
.L1:
	movl	(%rdi), %eax
	imull	(%rsi), %eax
	movl	%eax, (%rdi)
	cmpl	$1, %edx
	je	 .L0
	movl	4(%rdi), %eax
	imull	4(%rsi), %eax
	movl	%eax, 4(%rdi)
	cmpl	$2, %edx
	je	 .L0
	movl	8(%rdi), %eax
	imull	8(%rsi), %eax
	movl	%eax, 8(%rdi)
	cmpl	$3, %edx
	je	 .L0
	movl	12(%rdi), %eax
	imull	12(%rsi), %eax
	movl	%eax, 12(%rdi)
	cmpl	$4, %edx
	je	 .L0
	movl	16(%rdi), %eax
	imull	16(%rsi), %eax
	movl	%eax, 16(%rdi)
	cmpl	$5, %edx
	je	 .L0
	movl	20(%rdi), %eax
	imull	20(%rsi), %eax
	movl	%eax, 20(%rdi)
	cmpl	$6, %edx
	je	 .L0
	movl	24(%rdi), %eax
	imull	24(%rsi), %eax
	movl	%eax, 24(%rdi)
	jmp	 .L0
.L6:
	xorl	%ecx, %ecx
.L8:
	testb	$1, %r11b
	je	 .L9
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
.L9:
	cmpq	%r9, %r8
	je	 .L0
	addq	%r9, %rax
.L4:
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r10, %rcx
	andq	$3, %rdx
	je	 .L10
	nop
.L11:
	movl	(%rdi,%rax,4), %ebx
	imull	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L11
.L10:
	cmpq	$3, %rcx
	jb	 .L0
	nopw	(%rax,%rax)
.L12:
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
	cmpq	%rax, %r10
	jne	 .L12
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq