muleq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L2
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L2
.L1:
	xorl	%ecx, %ecx
.L9:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L3
	nopw	(%rax,%rax)
.L4:
	movl	(%rdi,%rcx,4), %eax
	imull	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L4
.L3:
	cmpq	$3, %r8
	jb	 .L0
	nop
.L5:
	movl	(%rdi,%rcx,4), %eax
	imull	(%rsi,%rcx,4), %eax
	movl	4(%rdi,%rcx,4), %edx
	movl	%eax, (%rdi,%rcx,4)
	imull	4(%rsi,%rcx,4), %edx
	movl	%edx, 4(%rdi,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	imull	8(%rsi,%rcx,4), %eax
	movl	%eax, 8(%rdi,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	imull	12(%rsi,%rcx,4), %eax
	movl	%eax, 12(%rdi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r9
	jne	 .L5
	jmp	 .L0
.L2:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L6
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
.L7:
	movdqu	(%rsi,%rdx,4), %xmm1
	movdqu	16(%rsi,%rdx,4), %xmm2
	movdqu	(%rdi,%rdx,4), %xmm3
	movdqu	16(%rdi,%rdx,4), %xmm4
	movdqu	32(%rdi,%rdx,4), %xmm5
	movdqu	48(%rdi,%rdx,4), %xmm0
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm3
	pshufd	$245, %xmm4, %xmm1
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm4
	movdqu	%xmm3, (%rdi,%rdx,4)
	movdqu	%xmm4, 16(%rdi,%rdx,4)
	movdqu	32(%rsi,%rdx,4), %xmm1
	movdqu	48(%rsi,%rdx,4), %xmm2
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm1, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm4, 32(%rdi,%rdx,4)
	movdqu	%xmm0, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L7
	testb	$1, %r8b
	je	 .L8
.L10:
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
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
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm3, 16(%rdi,%rdx,4)
.L8:
	cmpq	%r9, %rcx
	jne	 .L9
.L0:
	retq
.L6:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L10
	jmp	 .L8