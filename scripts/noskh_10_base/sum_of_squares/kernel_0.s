sum_of_squares:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	movl	$0, %r10d
	cmpl	$8, %esi
	jb	 .L1
	leal	-8(%rsi), %eax
	movl	%eax, %r8d
	shrl	$3, %r8d
	addl	$1, %r8d
	cmpl	$8, %eax
	jae	 .L2
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%edx, %edx
	xorl	%eax, %eax
.L4:
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
	movdqu	32(%rdi,%rdx,4), %xmm0
	movdqu	48(%rdi,%rdx,4), %xmm1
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
	movd	%xmm2, %ecx
	addl	%eax, %ecx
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
	addl	%ecx, %eax
	addq	$16, %rdx
	addq	$-2, %r9
	jne	 .L4
.L3:
	testb	$1, %r8b
	je	 .L5
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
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
	movd	%xmm0, %ecx
	addl	%ecx, %eax
.L5:
	movl	%esi, %r10d
	andl	$-8, %r10d
.L1:
	cmpl	%esi, %r10d
	jge	 .L0
	movl	%r10d, %ecx
	notl	%r10d
	addl	%esi, %r10d
	cmpl	$7, %r10d
	jb	 .L6
	addq	$1, %r10
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L7
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rcx,4), %r11
	addq	$48, %r11
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L8:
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
	jne	 .L8
	testb	$1, %r9b
	je	 .L9
.L10:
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
.L9:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rcx
	nopl	(%rax)
.L6:
	movl	(%rdi,%rcx,4), %edx
	imull	%edx, %edx
	addl	%edx, %eax
	addq	$1, %rcx
	cmpl	%esi, %ecx
	jl	 .L6
.L0:
	retq
.L7:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L10
	jmp	 .L9