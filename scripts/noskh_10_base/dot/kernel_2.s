dot:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	xorl	%eax, %eax
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r10d
	movl	$0, %ecx
	cmpl	$8, %edx
	jb	 .L1
	leaq	-8(%r10), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$8, %rax
	jae	 .L2
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	movq	%r8, %r9
	andq	$-2, %r9
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	nopw	(%rax,%rax)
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
	je	 .L1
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
	movd	%xmm1, %ebx
	addl	%ebx, %eax
	addq	$8, %rcx
.L1:
	cmpl	%edx, %ecx
	jge	 .L0
	movl	%ecx, %edx
	movq	%r10, %r8
	subq	%rdx, %r8
	cmpq	$8, %r8
	jb	 .L5
	movq	%r8, %r9
	andq	$-8, %r9
	movd	%eax, %xmm0
	leaq	-8(%r9), %rax
	movq	%rax, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rax, %rax
	je	 .L6
	movq	%r11, %rax
	andq	$-2, %rax
	leaq	(%rsi,%rdx,4), %r14
	addq	$48, %r14
	leaq	(%rdi,%rdx,4), %rbx
	addq	$48, %rbx
	pxor	%xmm1, %xmm1
	xorl	%ecx, %ecx
	nopl	(%rax)
.L7:
	movdqu	-48(%rbx,%rcx,4), %xmm5
	movdqu	-32(%rbx,%rcx,4), %xmm10
	movdqu	-16(%rbx,%rcx,4), %xmm9
	movdqu	(%rbx,%rcx,4), %xmm8
	movdqu	-48(%r14,%rcx,4), %xmm7
	movdqu	-32(%r14,%rcx,4), %xmm2
	movdqu	-16(%r14,%rcx,4), %xmm4
	movdqu	(%r14,%rcx,4), %xmm3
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
	addq	$16, %rcx
	addq	$-2, %rax
	jne	 .L7
	testb	$1, %r11b
	je	 .L8
.L9:
	addq	%rdx, %rcx
	movdqu	(%rdi,%rcx,4), %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm3
	movdqu	(%rsi,%rcx,4), %xmm4
	movdqu	16(%rsi,%rcx,4), %xmm5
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
.L8:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r9, %r8
	je	 .L0
	addq	%r9, %rdx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movl	(%rsi,%rdx,4), %ecx
	imull	(%rdi,%rdx,4), %ecx
	addl	%ecx, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r10
	jne	 .L5
.L0:
	popq	%rbx
	popq	%r14
	retq
.L6:
	pxor	%xmm1, %xmm1
	xorl	%ecx, %ecx
	testb	$1, %r11b
	jne	 .L9
	jmp	 .L8