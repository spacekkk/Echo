sum_of_squares:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	movl	$0, %ecx
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %r8d
	andl	$-8, %r8d
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	nop
.L2:
	movdqu	(%rdi,%rcx,4), %xmm0
	movdqu	16(%rdi,%rcx,4), %xmm1
	pshufd	$245, %xmm1, %xmm2
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %edx
	addl	%edx, %eax
	addq	$8, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
.L1:
	cmpl	%esi, %ecx
	jge	 .L0
	movl	%ecx, %ecx
	movl	%esi, %r11d
	movq	%r11, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L3
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L4
	movq	%r9, %rsi
	andq	$-2, %rsi
	leaq	(%rdi,%rcx,4), %rdx
	addq	$48, %rdx
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L5:
	movdqu	-48(%rdx,%rax,4), %xmm3
	movdqu	-32(%rdx,%rax,4), %xmm4
	movdqu	-16(%rdx,%rax,4), %xmm5
	movdqu	(%rdx,%rax,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm6, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	paddd	%xmm0, %xmm3
	pshufd	$245, %xmm4, %xmm0
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	paddd	%xmm1, %xmm4
	pshufd	$245, %xmm5, %xmm1
	pmuludq	%xmm5, %xmm5
	pshufd	$232, %xmm5, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm3, %xmm0
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm1
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	paddd	%xmm4, %xmm1
	addq	$16, %rax
	addq	$-2, %rsi
	jne	 .L5
	testb	$1, %r9b
	je	 .L6
.L7:
	addq	%rcx, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm3
	paddd	%xmm3, %xmm1
.L6:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rcx
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movl	(%rdi,%rcx,4), %edx
	imull	%edx, %edx
	addl	%edx, %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L3
.L0:
	retq
.L4:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L7
	jmp	 .L6