prod_sq_elts:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %ecx
	cmpl	$8, %esi
	jae	 .L1
	movl	$1, %eax
	xorl	%edx, %edx
	jmp	 .L2
.L0:
	movl	$1, %eax
	retq
.L1:
	movl	%ecx, %edx
	andl	$-8, %edx
	leaq	-8(%rdx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L3
	movq	%r8, %rax
	andq	$-2, %rax
	movdqa	, %xmm0 <prod_sq_elts+0x49>
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	nop
.L4:
	movdqu	(%rdi,%rsi,4), %xmm6
	movdqu	16(%rdi,%rsi,4), %xmm7
	movdqu	32(%rdi,%rsi,4), %xmm9
	movdqu	48(%rdi,%rsi,4), %xmm8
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
	jne	 .L4
	testb	$1, %r8b
	je	 .L5
.L7:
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
.L5:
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
	cmpq	%rcx, %rdx
	je	 .L6
	nopl	(%rax)
.L2:
	movl	(%rdi,%rdx,4), %esi
	imull	%esi, %eax
	imull	%esi, %eax
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	jne	 .L2
.L6:
	retq
.L3:
	movdqa	, %xmm0 <prod_sq_elts+0x1ab>
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	testb	$1, %r8b
	jne	 .L7
	jmp	 .L5