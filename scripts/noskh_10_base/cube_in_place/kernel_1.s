cube_in_place:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %eax
	addq	$-1, %rax
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	cmpq	$7, %rax
	jne	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L1:
	xorl	%eax, %eax
	jmp	 .L4
.L2:
	movq	%rcx, %rdx
	andq	$-2, %rdx
	xorl	%eax, %eax
	nopl	(%rax)
.L5:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	32(%rdi,%rax,4), %xmm1
	movdqu	48(%rdi,%rax,4), %xmm0
	pshufd	$245, %xmm2, %xmm4
	movdqa	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm5
	movdqa	%xmm2, %xmm6
	pmuludq	%xmm2, %xmm6
	pmuludq	%xmm2, %xmm6
	pshufd	$232, %xmm6, %xmm2
	pmuludq	%xmm4, %xmm5
	pshufd	$232, %xmm5, %xmm4
	punpckldq	%xmm4, %xmm2
	movdqu	%xmm2, (%rdi,%rax,4)
	pshufd	$245, %xmm3, %xmm2
	movdqa	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm4
	movdqa	%xmm3, %xmm5
	pmuludq	%xmm3, %xmm5
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm3
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm2
	punpckldq	%xmm2, %xmm3
	movdqu	%xmm3, 16(%rdi,%rax,4)
	pshufd	$245, %xmm1, %xmm2
	movdqa	%xmm2, %xmm3
	pmuludq	%xmm2, %xmm3
	movdqa	%xmm1, %xmm4
	pmuludq	%xmm1, %xmm4
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm1
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm1, 32(%rdi,%rax,4)
	pshufd	$245, %xmm0, %xmm1
	movdqa	%xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	movdqa	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %rdx
	jne	 .L5
.L3:
	testb	$1, %cl
	je	 .L4
	leaq	(,%rax,4), %rcx
	movdqu	(%rdi,%rax,4), %xmm0
	pshufd	$245, %xmm0, %xmm1
	movdqa	%xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	movdqa	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm0
	pshufd	$245, %xmm0, %xmm1
	movdqa	%xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	movdqa	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rcx)
	addq	$8, %rax
.L4:
	cmpl	%esi, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%esi, %r11d
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$8, %r10
	jb	 .L6
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L7
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movdqu	-48(%rcx,%rsi,4), %xmm2
	movdqu	-32(%rcx,%rsi,4), %xmm1
	movdqu	-16(%rcx,%rsi,4), %xmm9
	movdqu	(%rcx,%rsi,4), %xmm8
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
	movdqu	%xmm2, -48(%rcx,%rsi,4)
	movdqu	%xmm1, -32(%rcx,%rsi,4)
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
	movdqu	%xmm2, -16(%rcx,%rsi,4)
	movdqu	%xmm0, (%rcx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L8
	testb	$1, %r9b
	je	 .L9
.L10:
	addq	%rax, %rsi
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
.L9:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
	nop
.L6:
	movl	(%rdi,%rax,4), %ecx
	movl	%ecx, %edx
	imull	%ecx, %edx
	imull	%ecx, %edx
	movl	%edx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L6
.L0:
	retq
.L7:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L10
	jmp	 .L9