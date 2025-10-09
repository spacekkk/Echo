prod_sq_elts:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r11d
	xorl	%edx, %edx
	movl	$1, %eax
	cmpl	$8, %esi
	jb	 .L1
	movl	%r11d, %r8d
	andl	$-8, %r8d
	testq	%r8, %r8
	je	 .L1
	movl	$1, %eax
	xorl	%edx, %edx
	nopw	(%rax,%rax)
.L2:
	movl	(%rdi,%rdx,4), %esi
	movl	4(%rdi,%rdx,4), %ecx
	imull	%esi, %eax
	imull	%ecx, %esi
	imull	%eax, %esi
	movl	8(%rdi,%rdx,4), %eax
	imull	%eax, %ecx
	imull	%eax, %ecx
	imull	%esi, %ecx
	movl	12(%rdi,%rdx,4), %esi
	imull	%esi, %esi
	movl	16(%rdi,%rdx,4), %eax
	imull	%eax, %esi
	imull	%eax, %esi
	imull	%ecx, %esi
	movl	20(%rdi,%rdx,4), %eax
	imull	%eax, %eax
	movl	24(%rdi,%rdx,4), %ecx
	imull	%ecx, %eax
	imull	%ecx, %eax
	movl	28(%rdi,%rdx,4), %ecx
	imull	%ecx, %eax
	imull	%esi, %eax
	imull	%ecx, %eax
	addq	$8, %rdx
	cmpq	%r8, %rdx
	jb	 .L2
.L1:
	cmpq	%r11, %rdx
	jae	 .L3
	movq	%r11, %r9
	subq	%rdx, %r9
	cmpq	$8, %r9
	jb	 .L4
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm1
	movaps	, %xmm0 <prod_sq_elts+0xb3>
	movss	%xmm1, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L5
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rdx,4), %rcx
	addq	$48, %rcx
	movdqa	, %xmm1 <prod_sq_elts+0xe6>
	xorl	%esi, %esi
	nopl	(%rax,%rax)
.L6:
	movdqu	-48(%rcx,%rsi,4), %xmm6
	movdqu	-32(%rcx,%rsi,4), %xmm7
	movdqu	-16(%rcx,%rsi,4), %xmm9
	movdqu	(%rcx,%rsi,4), %xmm8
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
	jne	 .L6
	testb	$1, %r10b
	je	 .L7
.L8:
	addq	%rdx, %rsi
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
.L7:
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
	je	 .L3
	addq	%r8, %rdx
	nop
.L4:
	movl	(%rdi,%rdx,4), %ecx
	imull	%ecx, %eax
	imull	%ecx, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r11
	jne	 .L4
.L3:
	retq
.L0:
	movl	$1, %eax
	retq
.L5:
	movdqa	, %xmm1 <prod_sq_elts+0x251>
	xorl	%esi, %esi
	testb	$1, %r10b
	jne	 .L8
	jmp	 .L7