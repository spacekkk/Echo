binary_mul_sum:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L2
	leaq	(%rdi,%r8,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L2
.L1:
	xorl	%edx, %edx
	xorl	%r10d, %r10d
.L7:
	movq	%rdx, %r9
	notq	%r9
	testb	$1, %r8b
	jne	 .L3
	addq	%r8, %r9
	jne	 .L4
	jmp	 .L5
.L0:
	xorl	%eax, %eax
	retq
.L3:
	movl	(%rdi,%rdx,4), %eax
	addl	(%rsi,%rdx,4), %eax
	movl	%eax, (%rdi,%rdx,4)
	imull	(%rsi,%rdx,4), %eax
	addl	%r10d, %eax
	orq	$1, %rdx
	movl	%eax, %r10d
	addq	%r8, %r9
	je	 .L5
	nopl	(%rax)
.L4:
	movl	(%rdi,%rdx,4), %ecx
	movl	4(%rdi,%rdx,4), %eax
	addl	(%rsi,%rdx,4), %ecx
	movl	%ecx, (%rdi,%rdx,4)
	imull	(%rsi,%rdx,4), %ecx
	addl	4(%rsi,%rdx,4), %eax
	movl	%eax, 4(%rdi,%rdx,4)
	imull	4(%rsi,%rdx,4), %eax
	addl	%r10d, %ecx
	addl	%ecx, %eax
	addq	$2, %rdx
	movl	%eax, %r10d
	cmpq	%rdx, %r8
	jne	 .L4
	jmp	 .L5
.L2:
	movl	%r8d, %edx
	andl	$-8, %edx
	leaq	(,%r8,4), %rax
	andq	$-32, %rax
	pxor	%xmm0, %xmm0
	xorl	%ecx, %ecx
	pxor	%xmm1, %xmm1
.L6:
	movdqu	(%rsi,%rcx), %xmm2
	movdqu	16(%rsi,%rcx), %xmm3
	movdqu	(%rdi,%rcx), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	16(%rdi,%rcx), %xmm2
	paddd	%xmm3, %xmm2
	movdqu	%xmm4, (%rdi,%rcx)
	movdqu	%xmm2, 16(%rdi,%rcx)
	movdqu	(%rsi,%rcx), %xmm3
	movdqu	16(%rsi,%rcx), %xmm5
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm4, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm6, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	paddd	%xmm3, %xmm0
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	paddd	%xmm4, %xmm1
	addq	$32, %rcx
	cmpq	%rcx, %rax
	jne	 .L6
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %r10d
	movl	%r10d, %eax
	cmpq	%r8, %rdx
	jne	 .L7
.L5:
	retq