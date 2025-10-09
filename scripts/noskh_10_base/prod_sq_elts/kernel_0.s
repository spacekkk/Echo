prod_sq_elts:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %r8d
	movl	$1, %eax
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L2:
	movl	4(%rdi,%rcx,4), %edx
	imull	(%rdi,%rcx,4), %edx
	imull	8(%rdi,%rcx,4), %edx
	imull	12(%rdi,%rcx,4), %edx
	imull	16(%rdi,%rcx,4), %edx
	imull	20(%rdi,%rcx,4), %edx
	imull	24(%rdi,%rcx,4), %edx
	imull	28(%rdi,%rcx,4), %edx
	imull	%edx, %eax
	imull	%edx, %eax
	addq	$8, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
	cmpl	%esi, %ecx
	jl	 .L3
	jmp	 .L4
.L0:
	movl	$1, %eax
	retq
.L1:
	xorl	%ecx, %ecx
	movl	$1, %eax
	cmpl	%esi, %ecx
	jge	 .L4
.L3:
	movl	%ecx, %ecx
	movl	%esi, %r11d
	movq	%r11, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L5
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm1
	movaps	, %xmm0 <prod_sq_elts+0x9a>
	movss	%xmm1, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L6
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rcx,4), %rdx
	addq	$48, %rdx
	movdqa	, %xmm1 <prod_sq_elts+0xcd>
	xorl	%esi, %esi
	nop
.L7:
	movdqu	-48(%rdx,%rsi,4), %xmm6
	movdqu	-32(%rdx,%rsi,4), %xmm7
	movdqu	-16(%rdx,%rsi,4), %xmm9
	movdqu	(%rdx,%rsi,4), %xmm8
	pshufd	$245, %xmm6, %xmm2
	pshufd	$245, %xmm0, %xmm4
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm6, %xmm0
	pshufd	$245, %xmm7, %xmm5
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm7, %xmm1
	pmuludq	%xmm6, %xmm0
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm7, %xmm1
	pmuludq	%xmm5, %xmm3
	pshufd	$245, %xmm9, %xmm2
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm9, %xmm0
	pshufd	$245, %xmm8, %xmm5
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm8, %xmm1
	pmuludq	%xmm9, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm8, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	addq	$16, %rsi
	addq	$-2, %rax
	jne	 .L7
	testb	$1, %r10b
	je	 .L8
.L9:
	addq	%rcx, %rsi
	movdqu	(%rdi,%rsi,4), %xmm2
	movdqu	16(%rdi,%rsi,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pshufd	$245, %xmm0, %xmm5
	pmuludq	%xmm4, %xmm5
	pmuludq	%xmm2, %xmm0
	pshufd	$245, %xmm3, %xmm6
	pshufd	$245, %xmm1, %xmm7
	pmuludq	%xmm6, %xmm7
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm5
	pshufd	$232, %xmm5, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm7
	pshufd	$232, %xmm7, %xmm2
	punpckldq	%xmm2, %xmm1
.L8:
	pshufd	$245, %xmm0, %xmm2
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$170, %xmm3, %xmm1
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%r8, %r9
	je	 .L4
	addq	%r8, %rcx
	nop
.L5:
	movl	(%rdi,%rcx,4), %edx
	imull	%edx, %eax
	imull	%edx, %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L5
.L4:
	retq
.L6:
	movdqa	, %xmm1 <prod_sq_elts+0x22b>
	xorl	%esi, %esi
	testb	$1, %r10b
	jne	 .L9
	jmp	 .L8