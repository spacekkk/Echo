cube_in_place:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	cmpl	$8, %esi
	jae	 .L1
	xorl	%ecx, %ecx
	jmp	 .L2
.L1:
	movl	%eax, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rdx
	movq	%rdx, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rdx, %rdx
	je	 .L3
	movq	%r8, %rsi
	andq	$-2, %rsi
	xorl	%edx, %edx
	nopl	(%rax)
.L4:
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm1
	movdqu	32(%rdi,%rdx,4), %xmm9
	movdqu	48(%rdi,%rdx,4), %xmm8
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
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm1, 16(%rdi,%rdx,4)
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
	movdqu	%xmm2, 32(%rdi,%rdx,4)
	movdqu	%xmm0, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rsi
	jne	 .L4
	testb	$1, %r8b
	je	 .L5
.L6:
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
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
	movdqu	%xmm0, (%rdi,%rdx,4)
	movdqu	%xmm1, 16(%rdi,%rdx,4)
.L5:
	cmpq	%rax, %rcx
	je	 .L0
	nopl	(%rax)
.L2:
	movl	(%rdi,%rcx,4), %edx
	movl	%edx, %esi
	imull	%edx, %esi
	imull	%edx, %esi
	movl	%esi, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rax
	jne	 .L2
.L0:
	retq
.L3:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L6
	jmp	 .L5