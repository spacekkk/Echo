vmul:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %r8d
	xorl	%eax, %eax
	nop
.L2:
	movl	(%rdx,%rax,4), %ebx
	imull	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	movl	4(%rdx,%rax,4), %ebx
	imull	4(%rsi,%rax,4), %ebx
	movl	%ebx, 4(%rdi,%rax,4)
	movl	8(%rdx,%rax,4), %ebx
	imull	8(%rsi,%rax,4), %ebx
	movl	%ebx, 8(%rdi,%rax,4)
	movl	12(%rdx,%rax,4), %ebx
	imull	12(%rsi,%rax,4), %ebx
	movl	%ebx, 12(%rdi,%rax,4)
	movl	16(%rdx,%rax,4), %ebx
	imull	16(%rsi,%rax,4), %ebx
	movl	%ebx, 16(%rdi,%rax,4)
	movl	20(%rdx,%rax,4), %ebx
	imull	20(%rsi,%rax,4), %ebx
	movl	%ebx, 20(%rdi,%rax,4)
	movl	24(%rdx,%rax,4), %ebx
	imull	24(%rsi,%rax,4), %ebx
	movl	%ebx, 24(%rdi,%rax,4)
	movl	28(%rdx,%rax,4), %ebx
	imull	28(%rsi,%rax,4), %ebx
	movl	%ebx, 28(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%r8, %rax
	jb	 .L2
	cmpl	%ecx, %eax
	jge	 .L0
.L13:
	movl	%eax, %eax
	movl	%ecx, %r10d
	movq	%r10, %r8
	subq	%rax, %r8
	cmpq	$8, %r8
	jae	 .L3
.L7:
	movl	%r10d, %ebx
	subl	%eax, %ebx
	movq	%rax, %r8
	notq	%r8
	addq	%r10, %r8
	andq	$3, %rbx
	je	 .L4
	nopl	(%rax,%rax)
.L5:
	movl	(%rdx,%rax,4), %ecx
	imull	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rbx
	jne	 .L5
.L4:
	cmpq	$3, %r8
	jb	 .L0
	nop
.L6:
	movl	(%rdx,%rax,4), %ecx
	imull	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	4(%rdx,%rax,4), %ecx
	imull	4(%rsi,%rax,4), %ecx
	movl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rdx,%rax,4), %ecx
	imull	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rdx,%rax,4), %ecx
	imull	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r10
	jne	 .L6
	jmp	 .L0
.L3:
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rdi,%r10,4), %rbx
	leaq	(%rsi,%rax,4), %r9
	leaq	(%rsi,%r10,4), %r11
	leaq	(%rdx,%rax,4), %r14
	leaq	(%rdx,%r10,4), %r15
	cmpq	%r11, %rcx
	setb	%r11b
	cmpq	%rbx, %r9
	setb	%r9b
	cmpq	%r15, %rcx
	setb	%cl
	cmpq	%rbx, %r14
	setb	%bl
	testb	%r9b, %r11b
	jne	 .L7
	andb	%bl, %cl
	jne	 .L7
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rcx
	movq	%rcx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rcx, %rcx
	je	 .L8
	movq	%r11, %rbx
	andq	$-2, %rbx
	leaq	(%rdi,%rax,4), %r14
	addq	$48, %r14
	leaq	(%rdx,%rax,4), %r15
	addq	$48, %r15
	leaq	(%rsi,%rax,4), %r12
	addq	$48, %r12
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L9:
	movdqu	-48(%r12,%rcx,4), %xmm0
	movdqu	-32(%r12,%rcx,4), %xmm1
	movdqu	-48(%r15,%rcx,4), %xmm2
	movdqu	-32(%r15,%rcx,4), %xmm3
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
	movdqu	%xmm2, -48(%r14,%rcx,4)
	movdqu	%xmm3, -32(%r14,%rcx,4)
	movdqu	-16(%r12,%rcx,4), %xmm0
	movdqu	(%r12,%rcx,4), %xmm1
	movdqu	-16(%r15,%rcx,4), %xmm2
	movdqu	(%r15,%rcx,4), %xmm3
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
	movdqu	%xmm2, -16(%r14,%rcx,4)
	movdqu	%xmm3, (%r14,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rbx
	jne	 .L9
	testb	$1, %r11b
	je	 .L10
.L12:
	addq	%rax, %rcx
	movdqu	(%rsi,%rcx,4), %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm1
	movdqu	(%rdx,%rcx,4), %xmm2
	movdqu	16(%rdx,%rcx,4), %xmm3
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
.L10:
	cmpq	%r9, %r8
	jne	 .L11
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.L11:
	addq	%r9, %rax
	jmp	 .L7
.L8:
	xorl	%ecx, %ecx
	testb	$1, %r11b
	jne	 .L12
	jmp	 .L10
.L1:
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	jl	 .L13
	jmp	 .L0