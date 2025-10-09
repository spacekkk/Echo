muleq:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	andl	$-8, %r8d
	je	 .L1
	movl	%r8d, %r9d
	xorl	%ebx, %ebx
	nopl	(%rax,%rax)
.L2:
	movl	(%rdi,%rbx,4), %eax
	imull	(%rsi,%rbx,4), %eax
	movl	4(%rdi,%rbx,4), %ecx
	movl	%eax, (%rdi,%rbx,4)
	imull	4(%rsi,%rbx,4), %ecx
	movl	%ecx, 4(%rdi,%rbx,4)
	movl	8(%rdi,%rbx,4), %eax
	imull	8(%rsi,%rbx,4), %eax
	movl	%eax, 8(%rdi,%rbx,4)
	movl	12(%rdi,%rbx,4), %eax
	imull	12(%rsi,%rbx,4), %eax
	movl	%eax, 12(%rdi,%rbx,4)
	addq	$4, %rbx
	cmpq	%r9, %rbx
	jb	 .L2
.L1:
	cmpl	%edx, %r8d
	jge	 .L0
	movslq	%r8d, %rax
	movslq	%edx, %r10
	movq	%r10, %r8
	subq	%rax, %r8
	cmpq	$8, %r8
	jb	 .L3
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r10,4), %rbx
	cmpq	%rbx, %rcx
	jae	 .L4
	leaq	(%rdi,%r10,4), %rcx
	leaq	(%rsi,%rax,4), %rbx
	cmpq	%rcx, %rbx
	jb	 .L3
.L4:
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rcx
	movq	%rcx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rcx, %rcx
	je	 .L5
	movq	%r11, %r14
	andq	$-2, %r14
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r15
	addq	$48, %r15
	xorl	%ecx, %ecx
	nop
.L6:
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
	jne	 .L6
	testb	$1, %r11b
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
	cmpq	%r9, %r8
	je	 .L0
	addq	%r9, %rax
.L3:
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r10, %rcx
	andq	$3, %rdx
	je	 .L8
	nopw	(%rax,%rax)
.L9:
	movl	(%rdi,%rax,4), %ebx
	imull	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L9
.L8:
	cmpq	$3, %rcx
	jb	 .L0
	nopw	(%rax,%rax)
.L10:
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
	jne	 .L10
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.L5:
	xorl	%ecx, %ecx
	testb	$1, %r11b
	jne	 .L11
	jmp	 .L7