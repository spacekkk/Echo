sum_of_lists_multiplied_after_dividing_by_three:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testq	%rcx, %rcx
	je	 .L0
	cmpq	$4, %rcx
	jae	 .L1
	xorl	%r14d, %r14d
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	movslq	(%rdi,%r14,4), %rax
	movslq	(%rsi,%r14,4), %r8
	imulq	$1431655766, %rax, %rax
	movq	%rax, %rbx
	shrq	$63, %rbx
	shrq	$32, %rax
	addl	%ebx, %eax
	imulq	$1431655766, %r8, %rbx
	movq	%rbx, %r8
	shrq	$63, %r8
	shrq	$32, %rbx
	addl	%r8d, %ebx
	imull	%eax, %ebx
	movl	%ebx, (%rdx,%r14,4)
	addq	$1, %r14
	cmpq	%r14, %rcx
	jne	 .L2
.L0:
	popq	%rbx
	popq	%r14
	retq
.L1:
	leaq	(%rdx,%rcx,4), %r9
	leaq	(%rdi,%rcx,4), %rax
	cmpq	%rdx, %rax
	seta	%r10b
	leaq	(%rsi,%rcx,4), %rax
	cmpq	%rdi, %r9
	seta	%r11b
	cmpq	%rdx, %rax
	seta	%r8b
	cmpq	%rsi, %r9
	seta	%r9b
	xorl	%r14d, %r14d
	testb	%r11b, %r10b
	jne	 .L2
	andb	%r9b, %r8b
	jne	 .L2
	movq	%rcx, %r14
	andq	$-4, %r14
	leaq	-4(%r14), %r8
	movq	%r8, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%r8, %r8
	je	 .L3
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%r8d, %r8d
	movdqa	, %xmm0 <sum_of_lists_multiplied_after_dividing_by_three+0xcb>
	nopl	(%rax,%rax)
.L4:
	movdqu	(%rdi,%r8,4), %xmm1
	movdqu	(%rsi,%r8,4), %xmm2
	pshufd	$245, %xmm1, %xmm3
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm1, %xmm4
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm1
	movdqa	%xmm1, %xmm3
	psrld	$31, %xmm3
	paddd	%xmm1, %xmm3
	pshufd	$245, %xmm2, %xmm1
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm2
	movdqa	%xmm2, %xmm1
	psrld	$31, %xmm1
	paddd	%xmm2, %xmm1
	pshufd	$245, %xmm1, %xmm2
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm1, (%rdx,%r8,4)
	movdqu	16(%rdi,%r8,4), %xmm1
	movdqu	16(%rsi,%r8,4), %xmm2
	pshufd	$245, %xmm1, %xmm3
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm1, %xmm4
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm1
	movdqa	%xmm1, %xmm3
	psrld	$31, %xmm3
	paddd	%xmm1, %xmm3
	pshufd	$245, %xmm2, %xmm1
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm2
	movdqa	%xmm2, %xmm1
	psrld	$31, %xmm1
	paddd	%xmm2, %xmm1
	pshufd	$245, %xmm1, %xmm2
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm1, 16(%rdx,%r8,4)
	addq	$8, %r8
	addq	$-2, %r10
	jne	 .L4
	testb	$1, %r9b
	je	 .L5
.L6:
	movdqu	(%rdi,%r8,4), %xmm1
	movdqu	(%rsi,%r8,4), %xmm2
	movdqa	, %xmm0 <sum_of_lists_multiplied_after_dividing_by_three+0x243>
	pshufd	$245, %xmm1, %xmm3
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm1, %xmm4
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	pxor	%xmm3, %xmm3
	pand	%xmm0, %xmm4
	psubd	%xmm4, %xmm1
	movdqa	%xmm1, %xmm4
	psrld	$31, %xmm4
	paddd	%xmm1, %xmm4
	pshufd	$245, %xmm2, %xmm1
	pcmpgtd	%xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$237, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm1
	pshufd	$237, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	pand	%xmm0, %xmm3
	psubd	%xmm3, %xmm2
	movdqa	%xmm2, %xmm0
	psrld	$31, %xmm0
	paddd	%xmm2, %xmm0
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm4, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdx,%r8,4)
.L5:
	cmpq	%rcx, %r14
	jne	 .L2
	jmp	 .L0
.L3:
	xorl	%r8d, %r8d
	testb	$1, %r9b
	jne	 .L6
	jmp	 .L5