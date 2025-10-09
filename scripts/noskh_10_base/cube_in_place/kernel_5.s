cube_in_place:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jae	 .L1
	movl	%esi, %eax
	leaq	(%rdi,%rax,4), %rax
	jmp	 .L2
.L1:
	movl	%esi, %eax
	andl	$-8, %eax
	leaq	(%rdi,%rax,4), %rcx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L3:
	movdqu	(%rdi), %xmm0
	movdqu	16(%rdi), %xmm1
	pshufd	$245, %xmm0, %xmm2
	movdqa	%xmm2, %xmm3
	pmuludq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm4
	pmuludq	%xmm0, %xmm4
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm0
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm0
	movdqu	%xmm0, (%rdi)
	pshufd	$245, %xmm1, %xmm0
	movdqa	%xmm0, %xmm2
	pmuludq	%xmm0, %xmm2
	movdqa	%xmm1, %xmm3
	pmuludq	%xmm1, %xmm3
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm1
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm0
	punpckldq	%xmm0, %xmm1
	movdqu	%xmm1, 16(%rdi)
	addq	$32, %rdi
	cmpq	%rcx, %rdi
	jne	 .L3
	testl	%esi, %esi
	jle	 .L0
	movslq	%esi, %rax
	leaq	(%rcx,%rax,4), %rax
	movq	%rcx, %rdi
.L2:
	leaq	4(%rdi), %rdx
	cmpq	%rdx, %rax
	cmovaq	%rax, %rdx
	movq	%rdi, %rcx
	notq	%rcx
	addq	%rdx, %rcx
	cmpq	$28, %rcx
	jb	 .L4
	shrq	$2, %rcx
	addq	$1, %rcx
	movq	%rcx, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rdx
	movq	%rdx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rdx, %rdx
	je	 .L5
	movq	%r9, %rdx
	andq	$-2, %rdx
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L6:
	movdqu	(%rdi,%rsi,4), %xmm2
	movdqu	16(%rdi,%rsi,4), %xmm1
	movdqu	32(%rdi,%rsi,4), %xmm9
	movdqu	48(%rdi,%rsi,4), %xmm8
	pshufd	$245, %xmm2, %xmm4
	movdqa	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm5
	movdqa	%xmm2, %xmm6
	pmuludq	%xmm2, %xmm6
	pshufd	$245, %xmm1, %xmm0
	movdqa	%xmm0, %xmm7
	pmuludq	%xmm0, %xmm7
	movdqa	%xmm1, %xmm3
	pmuludq	%xmm1, %xmm3
	pmuludq	%xmm2, %xmm6
	pshufd	$232, %xmm6, %xmm2
	pmuludq	%xmm4, %xmm5
	pshufd	$232, %xmm5, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm1
	pmuludq	%xmm0, %xmm7
	pshufd	$232, %xmm7, %xmm0
	punpckldq	%xmm0, %xmm1
	movdqu	%xmm2, (%rdi,%rsi,4)
	movdqu	%xmm1, 16(%rdi,%rsi,4)
	pshufd	$245, %xmm9, %xmm0
	movdqa	%xmm0, %xmm1
	pmuludq	%xmm0, %xmm1
	movdqa	%xmm9, %xmm2
	pmuludq	%xmm9, %xmm2
	pshufd	$245, %xmm8, %xmm3
	movdqa	%xmm3, %xmm4
	pmuludq	%xmm3, %xmm4
	movdqa	%xmm8, %xmm5
	pmuludq	%xmm8, %xmm5
	pmuludq	%xmm9, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm2
	pmuludq	%xmm8, %xmm5
	pshufd	$232, %xmm5, %xmm0
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm2, 32(%rdi,%rsi,4)
	movdqu	%xmm0, 48(%rdi,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L6
	testb	$1, %r9b
	je	 .L7
.L8:
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	pshufd	$245, %xmm0, %xmm2
	movdqa	%xmm2, %xmm3
	pmuludq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm4
	pmuludq	%xmm0, %xmm4
	pshufd	$245, %xmm1, %xmm5
	movdqa	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm6
	movdqa	%xmm1, %xmm7
	pmuludq	%xmm1, %xmm7
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm0
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm1, %xmm7
	pshufd	$232, %xmm7, %xmm1
	pmuludq	%xmm5, %xmm6
	pshufd	$232, %xmm6, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm0, (%rdi,%rsi,4)
	movdqu	%xmm1, 16(%rdi,%rsi,4)
.L7:
	cmpq	%r8, %rcx
	je	 .L0
	leaq	(%rdi,%r8,4), %rdi
	nopl	(%rax)
.L4:
	movl	(%rdi), %ecx
	movl	%ecx, %edx
	imull	%ecx, %edx
	imull	%ecx, %edx
	movl	%edx, (%rdi)
	addq	$4, %rdi
	cmpq	%rax, %rdi
	jb	 .L4
.L0:
	retq
.L5:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L8
	jmp	 .L7