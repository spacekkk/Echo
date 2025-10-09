dot:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	xorl	%eax, %eax
	testl	%edx, %edx
	jle	 .L0
	movl	$0, %r8d
	cmpl	$8, %edx
	jb	 .L1
	leal	-8(%rdx), %eax
	movl	%eax, %r8d
	shrl	$3, %r8d
	addl	$1, %r8d
	cmpl	$8, %eax
	jae	 .L2
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%ecx, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movdqu	(%rdi,%rcx,4), %xmm4
	movdqu	16(%rdi,%rcx,4), %xmm5
	movdqu	32(%rdi,%rcx,4), %xmm8
	movdqu	48(%rdi,%rcx,4), %xmm2
	movdqu	(%rsi,%rcx,4), %xmm6
	movdqu	16(%rsi,%rcx,4), %xmm7
	movdqu	32(%rsi,%rcx,4), %xmm1
	movdqu	48(%rsi,%rcx,4), %xmm3
	pshufd	$245, %xmm7, %xmm0
	pmuludq	%xmm5, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$245, %xmm5, %xmm5
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm0
	punpckldq	%xmm0, %xmm7
	pshufd	$245, %xmm6, %xmm0
	pmuludq	%xmm4, %xmm6
	pshufd	$232, %xmm6, %xmm5
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm0
	punpckldq	%xmm0, %xmm5
	paddd	%xmm7, %xmm5
	pshufd	$238, %xmm5, %xmm0
	paddd	%xmm5, %xmm0
	pshufd	$85, %xmm0, %xmm4
	paddd	%xmm0, %xmm4
	movd	%xmm4, %ebx
	addl	%eax, %ebx
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm0
	punpckldq	%xmm0, %xmm3
	pshufd	$245, %xmm1, %xmm0
	pmuludq	%xmm8, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm8, %xmm2
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm0
	punpckldq	%xmm0, %xmm1
	paddd	%xmm3, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	addl	%ebx, %eax
	addq	$16, %rcx
	addq	$-2, %r9
	jne	 .L4
.L3:
	testb	$1, %r8b
	je	 .L5
	movdqu	(%rdi,%rcx,4), %xmm0
	movdqu	16(%rdi,%rcx,4), %xmm1
	movdqu	(%rsi,%rcx,4), %xmm2
	movdqu	16(%rsi,%rcx,4), %xmm3
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm1
	punpckldq	%xmm1, %xmm3
	pshufd	$245, %xmm2, %xmm1
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm3, %xmm2
	pshufd	$238, %xmm2, %xmm0
	paddd	%xmm2, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	addl	%ecx, %eax
.L5:
	movl	%edx, %r8d
	andl	$-8, %r8d
.L1:
	cmpl	%edx, %r8d
	jge	 .L0
	movl	%r8d, %ecx
	notl	%r8d
	addl	%edx, %r8d
	cmpl	$7, %r8d
	jb	 .L6
	addq	$1, %r8
	movq	%r8, %r9
	andq	$-8, %r9
	movd	%eax, %xmm0
	leaq	-8(%r9), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L7
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	(%rsi,%rcx,4), %r14
	addq	$48, %r14
	leaq	(%rdi,%rcx,4), %rbx
	addq	$48, %rbx
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L8:
	movdqu	-48(%rbx,%rax,4), %xmm5
	movdqu	-32(%rbx,%rax,4), %xmm10
	movdqu	-16(%rbx,%rax,4), %xmm9
	movdqu	(%rbx,%rax,4), %xmm8
	movdqu	-48(%r14,%rax,4), %xmm7
	movdqu	-32(%r14,%rax,4), %xmm2
	movdqu	-16(%r14,%rax,4), %xmm4
	movdqu	(%r14,%rax,4), %xmm3
	pshufd	$245, %xmm7, %xmm6
	pmuludq	%xmm5, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$245, %xmm5, %xmm5
	pmuludq	%xmm6, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm7
	paddd	%xmm0, %xmm7
	pshufd	$245, %xmm2, %xmm0
	pmuludq	%xmm10, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm10, %xmm5
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm1, %xmm2
	pshufd	$245, %xmm4, %xmm1
	pmuludq	%xmm9, %xmm4
	pshufd	$232, %xmm4, %xmm0
	pshufd	$245, %xmm9, %xmm4
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm7, %xmm0
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm8, %xmm3
	pshufd	$232, %xmm3, %xmm1
	pshufd	$245, %xmm8, %xmm3
	pmuludq	%xmm4, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	paddd	%xmm2, %xmm1
	addq	$16, %rax
	addq	$-2, %r11
	jne	 .L8
	testb	$1, %r10b
	je	 .L9
.L10:
	addq	%rcx, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	(%rsi,%rax,4), %xmm4
	movdqu	16(%rsi,%rax,4), %xmm5
	pshufd	$245, %xmm4, %xmm6
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	paddd	%xmm4, %xmm0
	pshufd	$245, %xmm5, %xmm2
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm4
	paddd	%xmm4, %xmm1
.L9:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r9, %r8
	je	 .L0
	addq	%r9, %rcx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movl	(%rsi,%rcx,4), %ebx
	imull	(%rdi,%rcx,4), %ebx
	addl	%ebx, %eax
	addq	$1, %rcx
	cmpl	%edx, %ecx
	jl	 .L6
.L0:
	popq	%rbx
	popq	%r14
	retq
.L7:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r10b
	jne	 .L10
	jmp	 .L9