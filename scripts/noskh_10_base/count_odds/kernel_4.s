count_odds:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %eax
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$7, %rax
	jne	 .L2
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	jmp	 .L3
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	jmp	 .L4
.L2:
	movq	%r8, %r9
	andq	$-2, %r9
	xorl	%ecx, %ecx
	movdqa	, %xmm0 <count_odds+0x48>
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L5:
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	movdqu	32(%rdi,%rcx,4), %xmm3
	movdqu	48(%rdi,%rcx,4), %xmm4
	pand	%xmm0, %xmm2
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	pshufd	$238, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	pshufd	$85, %xmm2, %xmm1
	paddd	%xmm2, %xmm1
	movd	%xmm1, %edx
	addl	%eax, %edx
	pand	%xmm0, %xmm4
	pand	%xmm0, %xmm3
	paddd	%xmm4, %xmm3
	pshufd	$238, %xmm3, %xmm1
	paddd	%xmm3, %xmm1
	pshufd	$85, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	movd	%xmm2, %eax
	addl	%edx, %eax
	addq	$16, %rcx
	addq	$-2, %r9
	jne	 .L5
.L3:
	testb	$1, %r8b
	je	 .L4
	movdqu	(%rdi,%rcx,4), %xmm0
	movdqu	16(%rdi,%rcx,4), %xmm1
	movdqa	, %xmm2 <count_odds+0xd2>
	pand	%xmm2, %xmm1
	pand	%xmm2, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %edx
	addl	%edx, %eax
	addq	$8, %rcx
.L4:
	cmpl	%esi, %ecx
	jge	 .L6
	movl	%ecx, %ecx
	movl	%esi, %r11d
	movq	%r11, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L7
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L8
	movq	%r9, %rsi
	andq	$-2, %rsi
	leaq	(%rdi,%rcx,4), %rdx
	addq	$48, %rdx
	pxor	%xmm3, %xmm3
	xorl	%eax, %eax
	movdqa	, %xmm2 <count_odds+0x157>
	movdqa	%xmm0, %xmm4
	nopl	(%rax,%rax)
.L9:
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
	jne	 .L9
	testb	$1, %r9b
	je	 .L10
.L11:
	addq	%rcx, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqa	, %xmm4 <count_odds+0x1c5>
	pand	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	pand	%xmm4, %xmm3
	paddd	%xmm3, %xmm1
.L10:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L6
	addq	%r8, %rcx
	nopw	(%rax,%rax)
.L7:
	movl	(%rdi,%rcx,4), %edx
	andl	$1, %edx
	addl	%edx, %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L7
.L6:
	retq
.L8:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L11
	jmp	 .L10