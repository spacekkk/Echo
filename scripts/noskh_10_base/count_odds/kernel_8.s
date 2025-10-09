count_odds:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	andl	$-8, %r8d
	je	 .L1
	xorl	%edx, %edx
	movdqa	, %xmm0 <count_odds+0x17>
	xorl	%eax, %eax
	nopl	(%rax)
.L2:
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	pand	%xmm0, %xmm2
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	pshufd	$238, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	pshufd	$85, %xmm2, %xmm1
	paddd	%xmm2, %xmm1
	movd	%xmm1, %ecx
	addl	%ecx, %eax
	addq	$8, %rdx
	cmpl	%edx, %r8d
	jg	 .L2
	cmpl	%esi, %r8d
	jl	 .L3
	jmp	 .L4
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%eax, %eax
	cmpl	%esi, %r8d
	jge	 .L4
.L3:
	movslq	%r8d, %rcx
	movslq	%esi, %r11
	movq	%r11, %r10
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
	movq	%r9, %rsi
	andq	$-2, %rsi
	leaq	(%rdi,%rcx,4), %rdx
	addq	$48, %rdx
	pxor	%xmm3, %xmm3
	xorl	%eax, %eax
	movdqa	, %xmm2 <count_odds+0xc6>
	movdqa	%xmm0, %xmm4
	nopw	(%rax,%rax)
.L7:
	movdqu	-48(%rdx,%rax,4), %xmm5
	movdqu	-32(%rdx,%rax,4), %xmm6
	movdqu	-16(%rdx,%rax,4), %xmm0
	movdqu	(%rdx,%rax,4), %xmm1
	pand	%xmm2, %xmm5
	paddd	%xmm4, %xmm5
	pand	%xmm2, %xmm6
	paddd	%xmm3, %xmm6
	pand	%xmm2, %xmm0
	paddd	%xmm5, %xmm0
	pand	%xmm2, %xmm1
	paddd	%xmm6, %xmm1
	addq	$16, %rax
	movdqa	%xmm0, %xmm4
	movdqa	%xmm1, %xmm3
	addq	$-2, %rsi
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L9:
	addq	%rcx, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqa	, %xmm4 <count_odds+0x135>
	pand	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	pand	%xmm4, %xmm3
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
	nopw	(%rax,%rax)
.L5:
	movl	(%rdi,%rcx,4), %edx
	andl	$1, %edx
	addl	%edx, %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L5
.L4:
	retq
.L6:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L9
	jmp	 .L8