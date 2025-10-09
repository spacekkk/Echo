muleq:
	.cfi_startproc
	pushq	%rbx
	testq	%rdx, %rdx
	jle	 .L0
	xorl	%eax, %eax
	cmpq	$8, %rdx
	jb	 .L1
	movq	%rdx, %rcx
	nopl	(%rax)
.L2:
	movl	(%rdi,%rax,4), %edx
	imull	(%rsi,%rax,4), %edx
	movl	4(%rdi,%rax,4), %ebx
	movl	%edx, (%rdi,%rax,4)
	imull	4(%rsi,%rax,4), %ebx
	movl	%ebx, 4(%rdi,%rax,4)
	movl	8(%rdi,%rax,4), %edx
	imull	8(%rsi,%rax,4), %edx
	movl	%edx, 8(%rdi,%rax,4)
	movl	12(%rdi,%rax,4), %edx
	imull	12(%rsi,%rax,4), %edx
	movl	%edx, 12(%rdi,%rax,4)
	movl	16(%rdi,%rax,4), %edx
	imull	16(%rsi,%rax,4), %edx
	movl	%edx, 16(%rdi,%rax,4)
	movl	20(%rdi,%rax,4), %edx
	imull	20(%rsi,%rax,4), %edx
	movl	%edx, 20(%rdi,%rax,4)
	movl	24(%rdi,%rax,4), %edx
	imull	24(%rsi,%rax,4), %edx
	movl	%edx, 24(%rdi,%rax,4)
	movl	28(%rdi,%rax,4), %edx
	imull	28(%rsi,%rax,4), %edx
	movl	%edx, 28(%rdi,%rax,4)
	leaq	-8(%rcx), %rdx
	addq	$8, %rax
	cmpq	$15, %rcx
	movq	%rdx, %rcx
	ja	 .L2
.L1:
	cmpq	$4, %rdx
	jb	 .L3
	nopl	(%rax)
.L4:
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
	leaq	-4(%rdx), %r8
	addq	$4, %rax
	cmpq	$7, %rdx
	movq	%r8, %rdx
	ja	 .L4
	testq	%r8, %r8
	jne	 .L5
	jmp	 .L0
.L3:
	movq	%rdx, %r8
	testq	%r8, %r8
	je	 .L0
.L5:
	cmpq	$8, %r8
	jb	 .L6
	leaq	(%rdi,%rax,4), %rdx
	leaq	(%r8,%rax), %rcx
	leaq	(%rsi,%rcx,4), %rbx
	cmpq	%rbx, %rdx
	jae	 .L7
	leaq	(%rdi,%rcx,4), %rcx
	leaq	(%rsi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jae	 .L7
.L6:
	xorl	%edx, %edx
.L13:
	movq	%rdx, %rcx
	orq	$1, %rcx
	testb	$1, %r8b
	je	 .L8
	addq	%rax, %rdx
	movl	(%rdi,%rdx,4), %ebx
	imull	(%rsi,%rdx,4), %ebx
	movl	%ebx, (%rdi,%rdx,4)
	movq	%rcx, %rdx
.L8:
	cmpq	%rcx, %r8
	je	 .L0
	leaq	(%rdi,%rax,4), %rcx
	addq	$4, %rcx
	leaq	(%rsi,%rax,4), %rax
	addq	$4, %rax
nopw	%cs:(%rax,%rax)
	nop
.L9:
	movl	-4(%rcx,%rdx,4), %esi
	imull	-4(%rax,%rdx,4), %esi
	movl	(%rcx,%rdx,4), %edi
	movl	%esi, -4(%rcx,%rdx,4)
	imull	(%rax,%rdx,4), %edi
	movl	%edi, (%rcx,%rdx,4)
	addq	$2, %rdx
	cmpq	%rdx, %r8
	jne	 .L9
	jmp	 .L0
.L7:
	movq	%r8, %rdx
	andq	$-8, %rdx
	leaq	-8(%rdx), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L10
	movq	%r9, %r10
	andq	$-2, %r10
	leaq	(%rdi,%rax,4), %r11
	addq	$48, %r11
	leaq	(%rsi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%ecx, %ecx
	nopl	(%rax)
.L11:
	movdqu	-48(%rbx,%rcx,4), %xmm1
	movdqu	-32(%rbx,%rcx,4), %xmm2
	movdqu	-48(%r11,%rcx,4), %xmm3
	movdqu	-32(%r11,%rcx,4), %xmm4
	movdqu	-16(%r11,%rcx,4), %xmm5
	movdqu	(%r11,%rcx,4), %xmm0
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
	movdqu	%xmm3, -48(%r11,%rcx,4)
	movdqu	%xmm4, -32(%r11,%rcx,4)
	movdqu	-16(%rbx,%rcx,4), %xmm1
	movdqu	(%rbx,%rcx,4), %xmm2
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
	movdqu	%xmm4, -16(%r11,%rcx,4)
	movdqu	%xmm0, (%r11,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r10
	jne	 .L11
	testb	$1, %r9b
	je	 .L12
.L14:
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
.L12:
	cmpq	%rdx, %r8
	jne	 .L13
.L0:
	popq	%rbx
	retq
.L10:
	xorl	%ecx, %ecx
	testb	$1, %r9b
	jne	 .L14
	jmp	 .L12