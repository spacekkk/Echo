sum_of_lists_multiplied_after_dividing_by_three:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	cmpq	$8, %rdx
	jb	 .L1
	movq	%rdx, %r8
	andq	$-8, %r8
	je	 .L1
	xorl	%ecx, %ecx
	nop
.L2:
	movl	(%rsi,%rcx,4), %eax
	imull	(%rdi,%rcx,4), %eax
	movl	%eax, (%rdi,%rcx,4)
	movl	4(%rdi,%rcx,4), %r9d
	imull	4(%rsi,%rcx,4), %r9d
	movl	8(%rdi,%rcx,4), %eax
	movl	%r9d, 4(%rdi,%rcx,4)
	imull	8(%rsi,%rcx,4), %eax
	movl	%eax, 8(%rdi,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	imull	12(%rsi,%rcx,4), %eax
	movl	%eax, 12(%rdi,%rcx,4)
	movl	16(%rdi,%rcx,4), %eax
	imull	16(%rsi,%rcx,4), %eax
	movl	%eax, 16(%rdi,%rcx,4)
	movl	20(%rdi,%rcx,4), %eax
	imull	20(%rsi,%rcx,4), %eax
	movl	%eax, 20(%rdi,%rcx,4)
	movl	24(%rdi,%rcx,4), %eax
	imull	24(%rsi,%rcx,4), %eax
	movl	%eax, 24(%rdi,%rcx,4)
	movl	28(%rdi,%rcx,4), %eax
	imull	28(%rsi,%rcx,4), %eax
	movl	%eax, 28(%rdi,%rcx,4)
	addq	$8, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
.L1:
	cmpq	$8, %rdx
	jb	 .L3
	leaq	(%rsi,%rdx,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L4
	leaq	(%rdi,%rdx,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L4
.L3:
	xorl	%r10d, %r10d
.L11:
	movq	%r10, %r8
	notq	%r8
	addq	%rdx, %r8
	movq	%rdx, %rcx
	andq	$3, %rcx
	je	 .L5
nopw	%cs:(%rax,%rax)
.L6:
	movl	(%rdi,%r10,4), %eax
	imull	(%rsi,%r10,4), %eax
	movl	%eax, (%rdi,%r10,4)
	addq	$1, %r10
	addq	$-1, %rcx
	jne	 .L6
.L5:
	cmpq	$3, %r8
	jb	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	movl	(%rdi,%r10,4), %eax
	imull	(%rsi,%r10,4), %eax
	movl	4(%rdi,%r10,4), %ecx
	movl	%eax, (%rdi,%r10,4)
	imull	4(%rsi,%r10,4), %ecx
	movl	%ecx, 4(%rdi,%r10,4)
	movl	8(%rdi,%r10,4), %eax
	imull	8(%rsi,%r10,4), %eax
	movl	%eax, 8(%rdi,%r10,4)
	movl	12(%rdi,%r10,4), %eax
	imull	12(%rsi,%r10,4), %eax
	movl	%eax, 12(%rdi,%r10,4)
	addq	$4, %r10
	cmpq	%r10, %rdx
	jne	 .L7
	jmp	 .L0
.L4:
	movq	%rdx, %r10
	andq	$-8, %r10
	leaq	-8(%r10), %rcx
	movq	%rcx, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rcx, %rcx
	je	 .L8
	movq	%r8, %r9
	andq	$-2, %r9
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L9:
	movdqu	(%rsi,%rcx,4), %xmm1
	movdqu	16(%rsi,%rcx,4), %xmm2
	movdqu	(%rdi,%rcx,4), %xmm3
	movdqu	16(%rdi,%rcx,4), %xmm4
	movdqu	32(%rdi,%rcx,4), %xmm5
	movdqu	48(%rdi,%rcx,4), %xmm0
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
	movdqu	%xmm3, (%rdi,%rcx,4)
	movdqu	%xmm4, 16(%rdi,%rcx,4)
	movdqu	32(%rsi,%rcx,4), %xmm1
	movdqu	48(%rsi,%rcx,4), %xmm2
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
	movdqu	%xmm4, 32(%rdi,%rcx,4)
	movdqu	%xmm0, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r9
	jne	 .L9
	testb	$1, %r8b
	je	 .L10
.L12:
	movdqu	(%rsi,%rcx,4), %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm1
	movdqu	(%rdi,%rcx,4), %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm3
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
	movdqu	%xmm2, (%rdi,%rcx,4)
	movdqu	%xmm3, 16(%rdi,%rcx,4)
.L10:
	cmpq	%rdx, %r10
	jne	 .L11
.L0:
	retq
.L8:
	xorl	%ecx, %ecx
	testb	$1, %r8b
	jne	 .L12
	jmp	 .L10