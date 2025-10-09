sum_of_lists_multiplied_after_dividing_by_three:
	.cfi_startproc
	pushq	%rbx
	testq	%rcx, %rcx
	je	 .L0
	leaq	-1(%rcx), %rax
	movl	%ecx, %r8d
	andl	$3, %r8d
	cmpq	$3, %rax
	jae	 .L1
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movq	%rcx, %r9
	andq	$-4, %r9
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L3:
	movslq	(%rdi,%rax,4), %rbx
	imulq	$1431655766, %rbx, %rbx
	shrq	$32, %rbx
	movl	%ebx, (%rdi,%rax,4)
	movslq	4(%rdi,%rax,4), %rbx
	imulq	$1431655766, %rbx, %rbx
	shrq	$32, %rbx
	movl	%ebx, 4(%rdi,%rax,4)
	movslq	8(%rdi,%rax,4), %rbx
	imulq	$1431655766, %rbx, %rbx
	shrq	$32, %rbx
	movl	%ebx, 8(%rdi,%rax,4)
	movslq	12(%rdi,%rax,4), %rbx
	imulq	$1431655766, %rbx, %rbx
	shrq	$32, %rbx
	movl	%ebx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r9
	jne	 .L3
.L2:
	testq	%r8, %r8
	je	 .L4
	leaq	(%rdi,%rax,4), %r9
	xorl	%r10d, %r10d
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movslq	(%r9,%r10,4), %rax
	imulq	$1431655766, %rax, %rax
	shrq	$32, %rax
	movl	%eax, (%r9,%r10,4)
	addq	$1, %r10
	cmpq	%r10, %r8
	jne	 .L5
.L4:
	testq	%rcx, %rcx
	je	 .L0
	cmpq	$8, %rcx
	jae	 .L6
	xorl	%r11d, %r11d
.L10:
	movq	%r11, %r8
	notq	%r8
	addq	%rcx, %r8
	movq	%rcx, %rax
	andq	$3, %rax
	je	 .L7
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movl	(%rdx,%r11,4), %ebx
	imull	(%rsi,%r11,4), %ebx
	movl	%ebx, (%rdi,%r11,4)
	addq	$1, %r11
	addq	$-1, %rax
	jne	 .L8
.L7:
	cmpq	$3, %r8
	jb	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L9:
	movl	(%rdx,%r11,4), %eax
	imull	(%rsi,%r11,4), %eax
	movl	%eax, (%rdi,%r11,4)
	movl	4(%rdx,%r11,4), %eax
	imull	4(%rsi,%r11,4), %eax
	movl	%eax, 4(%rdi,%r11,4)
	movl	8(%rdx,%r11,4), %eax
	imull	8(%rsi,%r11,4), %eax
	movl	%eax, 8(%rdi,%r11,4)
	movl	12(%rdx,%r11,4), %eax
	imull	12(%rsi,%r11,4), %eax
	movl	%eax, 12(%rdi,%r11,4)
	addq	$4, %r11
	cmpq	%r11, %rcx
	jne	 .L9
	jmp	 .L0
.L6:
	leaq	(%rdi,%rcx,4), %r8
	leaq	(%rsi,%rcx,4), %rax
	cmpq	%rdi, %rax
	seta	%r10b
	leaq	(%rdx,%rcx,4), %rax
	cmpq	%rsi, %r8
	seta	%bl
	cmpq	%rdi, %rax
	seta	%r9b
	cmpq	%rdx, %r8
	seta	%r8b
	xorl	%r11d, %r11d
	testb	%bl, %r10b
	jne	 .L10
	andb	%r8b, %r9b
	jne	 .L10
	movq	%rcx, %r11
	andq	$-8, %r11
	leaq	-8(%r11), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L11
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%r8d, %r8d
.L12:
	movdqu	(%rsi,%r8,4), %xmm0
	movdqu	16(%rsi,%r8,4), %xmm1
	movdqu	(%rdx,%r8,4), %xmm2
	movdqu	16(%rdx,%r8,4), %xmm3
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
	movdqu	%xmm2, (%rdi,%r8,4)
	movdqu	%xmm3, 16(%rdi,%r8,4)
	movdqu	32(%rsi,%r8,4), %xmm0
	movdqu	48(%rsi,%r8,4), %xmm1
	movdqu	32(%rdx,%r8,4), %xmm2
	movdqu	48(%rdx,%r8,4), %xmm3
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
	movdqu	%xmm2, 32(%rdi,%r8,4)
	movdqu	%xmm3, 48(%rdi,%r8,4)
	addq	$16, %r8
	addq	$-2, %r10
	jne	 .L12
	testb	$1, %r9b
	je	 .L13
.L14:
	movdqu	(%rsi,%r8,4), %xmm0
	movdqu	16(%rsi,%r8,4), %xmm1
	movdqu	(%rdx,%r8,4), %xmm2
	movdqu	16(%rdx,%r8,4), %xmm3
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
	movdqu	%xmm2, (%rdi,%r8,4)
	movdqu	%xmm3, 16(%rdi,%r8,4)
.L13:
	cmpq	%rcx, %r11
	jne	 .L10
.L0:
	popq	%rbx
	retq
.L11:
	xorl	%r8d, %r8d
	testb	$1, %r9b
	jne	 .L14
	jmp	 .L13