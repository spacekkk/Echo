sum_of_squares:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	cmpq	$8, %rsi
	jb	 .L1
	movq	%rsi, %rax
	andq	$-8, %rax
	je	 .L1
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$7, %rax
	jne	 .L2
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	jmp	 .L3
.L1:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
.L10:
	cmpq	%rsi, %rcx
	jae	 .L4
	movq	%rsi, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L5
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L6
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rcx,4), %r11
	addq	$48, %r11
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	nop
.L7:
	movdqu	-48(%r11,%rax,4), %xmm3
	movdqu	-32(%r11,%rax,4), %xmm4
	movdqu	-16(%r11,%rax,4), %xmm5
	movdqu	(%r11,%rax,4), %xmm2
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
	addq	$-2, %rdx
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L11:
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
.L8:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L4
	addq	%r8, %rcx
	nopl	(%rax)
.L5:
	movl	(%rdi,%rcx,4), %edx
	imull	%edx, %edx
	addl	%edx, %eax
	addq	$1, %rcx
	cmpq	%rcx, %rsi
	jne	 .L5
.L4:
	retq
.L0:
	xorl	%eax, %eax
	retq
.L2:
	movq	%r8, %r9
	andq	$-2, %r9
	xorl	%eax, %eax
	xorl	%ecx, %ecx
.L9:
	movdqu	(%rdi,%rcx,4), %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm3
	movdqu	32(%rdi,%rcx,4), %xmm0
	movdqu	48(%rdi,%rcx,4), %xmm1
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	paddd	%xmm3, %xmm2
	pshufd	$238, %xmm2, %xmm3
	paddd	%xmm2, %xmm3
	pshufd	$85, %xmm3, %xmm2
	paddd	%xmm3, %xmm2
	movd	%xmm2, %edx
	addl	%eax, %edx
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
	movd	%xmm0, %eax
	addl	%edx, %eax
	addq	$16, %rcx
	addq	$-2, %r9
	jne	 .L9
.L3:
	testb	$1, %r8b
	je	 .L10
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
	addl	%eax, %edx
	addq	$8, %rcx
	movl	%edx, %eax
	jmp	 .L10
.L6:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L11
	jmp	 .L8