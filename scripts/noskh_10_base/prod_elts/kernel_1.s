prod_elts:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	xorl	%r8d, %r8d
	cmpl	$8, %esi
	cmovael	%eax, %r8d
	testl	%r8d, %r8d
	je	 .L1
	movl	%r8d, %edx
	movl	$1, %eax
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	imull	(%rdi,%rcx,4), %eax
	imull	4(%rdi,%rcx,4), %eax
	imull	8(%rdi,%rcx,4), %eax
	imull	12(%rdi,%rcx,4), %eax
	imull	16(%rdi,%rcx,4), %eax
	imull	20(%rdi,%rcx,4), %eax
	imull	24(%rdi,%rcx,4), %eax
	imull	28(%rdi,%rcx,4), %eax
	addq	$8, %rcx
	cmpq	%rdx, %rcx
	jb	 .L2
	cmpl	%esi, %r8d
	jl	 .L3
	jmp	 .L4
.L0:
	movl	$1, %eax
	retq
.L1:
	movl	$1, %eax
	cmpl	%esi, %r8d
	jge	 .L4
.L3:
	movslq	%r8d, %rcx
	movslq	%esi, %r11
	movq	%r11, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L5
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm1
	movaps	, %xmm0 <prod_elts+0xa6>
	movss	%xmm1, %xmm0
	leaq	-8(%r8), %rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %r10d
	andl	$3, %r10d
	cmpq	$24, %rdx
	jae	 .L6
	movdqa	, %xmm1 <prod_elts+0xce>
	xorl	%esi, %esi
	jmp	 .L7
.L6:
	andq	$-4, %rax
	leaq	(%rdi,%rcx,4), %rdx
	addq	$112, %rdx
	movdqa	, %xmm1 <prod_elts+0xe9>
	xorl	%esi, %esi
	nopl	(%rax,%rax)
.L8:
	movdqu	-112(%rdx,%rsi,4), %xmm3
	movdqu	-96(%rdx,%rsi,4), %xmm2
	movdqu	-80(%rdx,%rsi,4), %xmm4
	movdqu	-64(%rdx,%rsi,4), %xmm5
	pshufd	$245, %xmm3, %xmm6
	pshufd	$245, %xmm0, %xmm7
	pmuludq	%xmm6, %xmm7
	pmuludq	%xmm0, %xmm3
	pshufd	$245, %xmm2, %xmm0
	pshufd	$245, %xmm1, %xmm6
	pmuludq	%xmm0, %xmm6
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm4, %xmm3
	pshufd	$245, %xmm4, %xmm0
	pmuludq	%xmm7, %xmm0
	pmuludq	%xmm5, %xmm2
	pshufd	$245, %xmm5, %xmm1
	pmuludq	%xmm6, %xmm1
	movdqu	-48(%rdx,%rsi,4), %xmm4
	movdqu	-32(%rdx,%rsi,4), %xmm5
	pshufd	$245, %xmm4, %xmm6
	pmuludq	%xmm0, %xmm6
	pmuludq	%xmm4, %xmm3
	pshufd	$245, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm4
	pmuludq	%xmm5, %xmm2
	movdqu	-16(%rdx,%rsi,4), %xmm1
	movdqu	(%rdx,%rsi,4), %xmm5
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	pmuludq	%xmm5, %xmm2
	pshufd	$232, %xmm2, %xmm1
	pshufd	$245, %xmm5, %xmm2
	pmuludq	%xmm4, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	addq	$32, %rsi
	addq	$-4, %rax
	jne	 .L8
.L7:
	movdqa	%xmm0, %xmm2
	movdqa	%xmm1, %xmm3
	testq	%r10, %r10
	je	 .L9
	addq	%rcx, %rsi
	leaq	(%rdi,%rsi,4), %rax
	addq	$16, %rax
	shlq	$5, %r10
	xorl	%edx, %edx
	nopl	(%rax)
.L10:
	movdqu	-16(%rax,%rdx), %xmm2
	movdqu	(%rax,%rdx), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	addq	$32, %rdx
	movdqa	%xmm2, %xmm0
	movdqa	%xmm3, %xmm1
	cmpq	%rdx, %r10
	jne	 .L10
.L9:
	pshufd	$245, %xmm2, %xmm0
	pshufd	$245, %xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm3
	pshufd	$238, %xmm3, %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$170, %xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm0, %xmm2
	movd	%xmm2, %eax
	cmpq	%r8, %r9
	je	 .L4
	addq	%r8, %rcx
.L5:
	imull	(%rdi,%rcx,4), %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L5
.L4:
	retq