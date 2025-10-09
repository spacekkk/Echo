fourth_in_place:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %ecx
	andl	$-8, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L2:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm0, %xmm0
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	movdqu	%xmm0, (%rdi,%rax,4)
	pshufd	$245, %xmm1, %xmm0
	pmuludq	%xmm0, %xmm0
	pmuludq	%xmm1, %xmm1
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	movdqu	%xmm1, 16(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%rcx, %rax
	jb	 .L2
.L1:
	cmpl	%esi, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%esi, %r11d
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$8, %r10
	jb	 .L3
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L4
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movdqu	-48(%rcx,%rsi,4), %xmm2
	movdqu	-32(%rcx,%rsi,4), %xmm3
	movdqu	-16(%rcx,%rsi,4), %xmm1
	movdqu	(%rcx,%rsi,4), %xmm0
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm4, %xmm4
	pmuludq	%xmm2, %xmm2
	pshufd	$245, %xmm3, %xmm5
	pmuludq	%xmm5, %xmm5
	pmuludq	%xmm3, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm5, %xmm5
	pshufd	$232, %xmm5, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, -48(%rcx,%rsi,4)
	movdqu	%xmm3, -32(%rcx,%rsi,4)
	pshufd	$245, %xmm1, %xmm2
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm1, %xmm1
	pshufd	$245, %xmm0, %xmm3
	pmuludq	%xmm3, %xmm3
	pmuludq	%xmm0, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm0
	movdqu	%xmm1, -16(%rcx,%rsi,4)
	movdqu	%xmm0, (%rcx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L5
	testb	$1, %r9b
	je	 .L6
.L7:
	addq	%rax, %rsi
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm0, %xmm0
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm3, %xmm3
	pmuludq	%xmm1, %xmm1
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm0, (%rdi,%rsi,4)
	movdqu	%xmm1, 16(%rdi,%rsi,4)
.L6:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movl	(%rdi,%rax,4), %ecx
	imull	%ecx, %ecx
	imull	%ecx, %ecx
	movl	%ecx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L3
.L0:
	retq
.L4:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L7
	jmp	 .L6