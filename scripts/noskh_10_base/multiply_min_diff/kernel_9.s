multiply_min_diff:
	.cfi_startproc
	testq	%rcx, %rcx
	je	 .L0
	cmpq	$8, %rcx
	jae	 .L1
	movl	$2147483647, %r9d
	xorl	%r8d, %r8d
	jmp	 .L2
.L1:
	movq	%rcx, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L3
	movq	%r9, %r10
	andq	$-2, %r10
	movdqa	, %xmm0 <multiply_min_diff+0x4b>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movdqu	(%rdi,%rax,4), %xmm4
	movdqu	16(%rdi,%rax,4), %xmm5
	movdqu	32(%rdi,%rax,4), %xmm3
	movdqu	48(%rdi,%rax,4), %xmm2
	movdqu	(%rsi,%rax,4), %xmm6
	psubd	%xmm6, %xmm4
	movdqu	16(%rsi,%rax,4), %xmm6
	psubd	%xmm6, %xmm5
	movdqu	32(%rsi,%rax,4), %xmm6
	psubd	%xmm6, %xmm3
	movdqu	48(%rsi,%rax,4), %xmm6
	psubd	%xmm6, %xmm2
	movdqa	%xmm0, %xmm6
	pcmpgtd	%xmm4, %xmm6
	pand	%xmm6, %xmm4
	pandn	%xmm0, %xmm6
	por	%xmm4, %xmm6
	movdqa	%xmm1, %xmm4
	pcmpgtd	%xmm5, %xmm4
	pand	%xmm4, %xmm5
	pandn	%xmm1, %xmm4
	por	%xmm5, %xmm4
	movdqa	%xmm6, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm3
	pandn	%xmm6, %xmm0
	por	%xmm3, %xmm0
	movdqa	%xmm4, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm4, %xmm1
	por	%xmm2, %xmm1
	addq	$16, %rax
	addq	$-2, %r10
	jne	 .L4
	testb	$1, %r9b
	je	 .L5
.L10:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	(%rsi,%rax,4), %xmm4
	psubd	%xmm4, %xmm2
	movdqu	16(%rsi,%rax,4), %xmm4
	psubd	%xmm4, %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm2
	pandn	%xmm0, %xmm4
	por	%xmm2, %xmm4
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm3, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm1, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
.L5:
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	pshufd	$238, %xmm2, %xmm0
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm0
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %r9d
	cmpq	%rcx, %r8
	je	 .L6
.L2:
	movl	(%rdi,%r8,4), %eax
	subl	(%rsi,%r8,4), %eax
	cmpl	%r9d, %eax
	cmovll	%eax, %r9d
	addq	$1, %r8
	cmpq	%r8, %rcx
	jne	 .L2
.L6:
	cmpq	$7, %rcx
	jbe	 .L7
	movl	%ecx, %r8d
	andl	$3, %r8d
	xorl	%esi, %esi
	andq	$-4, %rcx
	je	 .L8
	nopl	(%rax)
.L9:
	movl	(%rdi,%rsi,4), %eax
	subl	%r9d, %eax
	movl	%eax, (%rdx,%rsi,4)
	movl	4(%rdi,%rsi,4), %eax
	subl	%r9d, %eax
	movl	%eax, 4(%rdx,%rsi,4)
	movl	8(%rdi,%rsi,4), %eax
	subl	%r9d, %eax
	movl	%eax, 8(%rdx,%rsi,4)
	movl	12(%rdi,%rsi,4), %eax
	subl	%r9d, %eax
	movl	%eax, 12(%rdx,%rsi,4)
	addq	$4, %rsi
	cmpq	%rcx, %rsi
	jb	 .L9
.L8:
	testq	%r8, %r8
	je	 .L0
	movl	(%rdi,%rsi,4), %eax
	subl	%r9d, %eax
	movl	%eax, (%rdx,%rsi,4)
	cmpl	$1, %r8d
	je	 .L0
	movl	4(%rdi,%rsi,4), %eax
	subl	%r9d, %eax
	movl	%eax, 4(%rdx,%rsi,4)
	cmpl	$2, %r8d
	je	 .L0
	movl	8(%rdi,%rsi,4), %eax
	subl	%r9d, %eax
	movl	%eax, 8(%rdx,%rsi,4)
	retq
.L7:
	movl	(%rdi), %eax
	subl	%r9d, %eax
	movl	$1, %esi
	movl	%eax, (%rdx)
	cmpq	$2, %rcx
	cmovaeq	%rcx, %rsi
	jb	 .L0
	movl	4(%rdi), %eax
	subl	%r9d, %eax
	movl	%eax, 4(%rdx)
	cmpq	$2, %rsi
	je	 .L0
	movl	8(%rdi), %eax
	subl	%r9d, %eax
	movl	%eax, 8(%rdx)
	cmpq	$3, %rsi
	je	 .L0
	movl	12(%rdi), %eax
	subl	%r9d, %eax
	movl	%eax, 12(%rdx)
	cmpq	$4, %rsi
	je	 .L0
	movl	16(%rdi), %eax
	subl	%r9d, %eax
	movl	%eax, 16(%rdx)
	cmpq	$5, %rsi
	je	 .L0
	movl	20(%rdi), %eax
	subl	%r9d, %eax
	movl	%eax, 20(%rdx)
	cmpq	$6, %rsi
	je	 .L0
	movl	24(%rdi), %eax
	subl	%r9d, %eax
	movl	%eax, 24(%rdx)
.L0:
	retq
.L3:
	movdqa	, %xmm0 <multiply_min_diff+0x2af>
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r9b
	jne	 .L10
	jmp	 .L5