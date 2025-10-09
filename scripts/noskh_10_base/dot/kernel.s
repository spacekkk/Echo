dot:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jae	 .L1
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%r9d, %edx
	andl	$-8, %edx
	leaq	-8(%rdx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L3
	movq	%r8, %rcx
	andq	$-2, %rcx
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	pxor	%xmm1, %xmm1
	nopw	(%rax,%rax)
.L4:
	movdqu	(%rdi,%rax,4), %xmm5
	movdqu	16(%rdi,%rax,4), %xmm10
	movdqu	32(%rdi,%rax,4), %xmm9
	movdqu	48(%rdi,%rax,4), %xmm8
	movdqu	(%rsi,%rax,4), %xmm7
	movdqu	16(%rsi,%rax,4), %xmm2
	movdqu	32(%rsi,%rax,4), %xmm4
	movdqu	48(%rsi,%rax,4), %xmm3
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
	addq	$-2, %rcx
	jne	 .L4
	testb	$1, %r8b
	je	 .L5
.L7:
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
.L5:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r9, %rdx
	je	 .L6
	nopl	(%rax,%rax)
.L2:
	movl	(%rsi,%rdx,4), %ecx
	imull	(%rdi,%rdx,4), %ecx
	addl	%ecx, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r9
	jne	 .L2
.L6:
	retq
.L3:
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	pxor	%xmm1, %xmm1
	testb	$1, %r8b
	jne	 .L7
	jmp	 .L5