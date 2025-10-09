fourth_in_place:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	andl	$-8, %r8d
	je	 .L1
	movl	%r8d, %ecx
	addq	$-1, %rcx
	movq	%rcx, %rax
	shrq	$3, %rax
	addq	$1, %rax
	cmpq	$7, %rcx
	jne	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
.L2:
	movq	%rax, %rdx
	andq	$-2, %rdx
	xorl	%ecx, %ecx
	nopl	(%rax)
.L4:
	movdqu	(%rdi,%rcx,4), %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm3
	movdqu	32(%rdi,%rcx,4), %xmm1
	movdqu	48(%rdi,%rcx,4), %xmm0
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm4, %xmm4
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	movdqu	%xmm2, (%rdi,%rcx,4)
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm3, %xmm3
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm3
	movdqu	%xmm3, 16(%rdi,%rcx,4)
	pshufd	$245, %xmm1, %xmm2
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm1, %xmm1
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm1, 32(%rdi,%rcx,4)
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm1, %xmm1
	pmuludq	%xmm0, %xmm0
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rdx
	jne	 .L4
.L3:
	testb	$1, %al
	je	 .L1
	leaq	(,%rcx,4), %rax
	movdqu	(%rdi,%rcx,4), %xmm0
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm1, %xmm1
	pmuludq	%xmm0, %xmm0
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rcx,4)
	orq	$16, %rax
	movdqu	(%rdi,%rax), %xmm0
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm1, %xmm1
	pmuludq	%xmm0, %xmm0
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rax)
.L1:
	cmpl	%esi, %r8d
	jge	 .L0
	movslq	%r8d, %rax
	movslq	%esi, %r11
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$8, %r10
	jb	 .L5
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L6
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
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
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L9:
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
.L8:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
nopw	%cs:(%rax,%rax)
	nop
.L5:
	movl	(%rdi,%rax,4), %ecx
	imull	%ecx, %ecx
	imull	%ecx, %ecx
	movl	%ecx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L5
.L0:
	retq
.L6:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L9
	jmp	 .L8