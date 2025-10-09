negate:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	leal	-8(%rsi), %eax
	shrl	$3, %eax
	addl	$1, %eax
	leaq	(%rax,%rax), %rcx
	addq	$-1, %rcx
	movq	%rcx, %r8
	shrq	%r8
	addq	$1, %r8
	cmpq	$1, %rcx
	jne	 .L2
	xorl	%edx, %edx
	jmp	 .L3
.L1:
	negl	(%rdi)
	cmpl	$1, %esi
	je	 .L0
	negl	4(%rdi)
	cmpl	$2, %esi
	je	 .L0
	negl	8(%rdi)
	cmpl	$3, %esi
	je	 .L0
	negl	12(%rdi)
	cmpl	$4, %esi
	je	 .L0
	negl	16(%rdi)
	cmpl	$5, %esi
	je	 .L0
	negl	20(%rdi)
	cmpl	$6, %esi
	je	 .L0
	negl	24(%rdi)
	jmp	 .L0
.L2:
	movabsq	$9223372036854775806, %rcx
	andq	%r8, %rcx
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	movdqu	32(%rdi,%rdx,4), %xmm2
	movdqu	48(%rdi,%rdx,4), %xmm3
	pxor	%xmm4, %xmm4
	psubd	%xmm0, %xmm4
	movdqu	%xmm4, (%rdi,%rdx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, 16(%rdi,%rdx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm2, %xmm0
	movdqu	%xmm0, 32(%rdi,%rdx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm3, %xmm0
	movdqu	%xmm0, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L4
.L3:
	testb	$1, %r8b
	je	 .L5
	leaq	(,%rdx,4), %rcx
	movdqu	(%rdi,%rdx,4), %xmm0
	pxor	%xmm1, %xmm1
	pxor	%xmm2, %xmm2
	psubd	%xmm0, %xmm2
	movdqu	%xmm2, (%rdi,%rdx,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx)
.L5:
	shll	$3, %eax
	cmpl	%esi, %eax
	jge	 .L0
	cltq
	movslq	%esi, %r11
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$8, %r10
	jb	 .L6
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L7
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%esi, %esi
	nop
.L8:
	movdqu	-48(%rcx,%rsi,4), %xmm0
	movdqu	-32(%rcx,%rsi,4), %xmm1
	movdqu	-16(%rcx,%rsi,4), %xmm2
	movdqu	(%rcx,%rsi,4), %xmm3
	pxor	%xmm4, %xmm4
	psubd	%xmm0, %xmm4
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm4, -48(%rcx,%rsi,4)
	movdqu	%xmm0, -32(%rcx,%rsi,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm2, %xmm0
	pxor	%xmm1, %xmm1
	psubd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%rcx,%rsi,4)
	movdqu	%xmm1, (%rcx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L8
	testb	$1, %r9b
	je	 .L9
.L10:
	addq	%rax, %rsi
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	pxor	%xmm2, %xmm2
	pxor	%xmm3, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm1, %xmm2
	movdqu	%xmm3, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
.L9:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
	nop
.L6:
	negl	(%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L6
.L0:
	retq
.L7:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L10
	jmp	 .L9