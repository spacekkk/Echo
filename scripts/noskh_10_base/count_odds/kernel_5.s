count_odds:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r9d
	andl	$-8, %r9d
	xorl	%eax, %eax
	cmpl	$8, %esi
	cmovbl	%eax, %r9d
	testl	%r9d, %r9d
	je	 .L1
	movl	%r9d, %eax
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$7, %rax
	jne	 .L2
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L3
.L0:
	xorl	%eax, %eax
	retq
.L2:
	movq	%r8, %r10
	andq	$-2, %r10
	xorl	%edx, %edx
	movdqa	, %xmm0 <count_odds+0x52>
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	movdqu	32(%rdi,%rdx,4), %xmm3
	movdqu	48(%rdi,%rdx,4), %xmm4
	pand	%xmm0, %xmm2
	pand	%xmm0, %xmm1
	paddd	%xmm2, %xmm1
	pshufd	$238, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	pshufd	$85, %xmm2, %xmm1
	paddd	%xmm2, %xmm1
	movd	%xmm1, %ecx
	addl	%eax, %ecx
	pand	%xmm0, %xmm4
	pand	%xmm0, %xmm3
	paddd	%xmm4, %xmm3
	pshufd	$238, %xmm3, %xmm1
	paddd	%xmm3, %xmm1
	pshufd	$85, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	movd	%xmm2, %eax
	addl	%ecx, %eax
	addq	$16, %rdx
	addq	$-2, %r10
	jne	 .L4
.L3:
	testb	$1, %r8b
	je	 .L1
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	movdqa	, %xmm2 <count_odds+0xe2>
	pand	%xmm2, %xmm1
	pand	%xmm2, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %ecx
	addl	%ecx, %eax
.L1:
	cmpl	%esi, %r9d
	jge	 .L5
	movslq	%r9d, %rcx
	movslq	%esi, %r11
	movq	%r11, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L6
	movq	%r10, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L7
	movq	%r9, %rsi
	andq	$-2, %rsi
	leaq	(%rdi,%rcx,4), %rdx
	addq	$48, %rdx
	pxor	%xmm3, %xmm3
	xorl	%eax, %eax
	movdqa	, %xmm2 <count_odds+0x165>
	movdqa	%xmm0, %xmm4
	nopl	(%rax)
.L8:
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
	jne	 .L8
	testb	$1, %r9b
	je	 .L9
.L10:
	addq	%rcx, %rax
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqa	, %xmm4 <count_odds+0x1d5>
	pand	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	pand	%xmm4, %xmm3
	paddd	%xmm3, %xmm1
.L9:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r10
	je	 .L5
	addq	%r8, %rcx
	nopw	(%rax,%rax)
.L6:
	movl	(%rdi,%rcx,4), %edx
	andl	$1, %edx
	addl	%edx, %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L6
.L5:
	retq
.L7:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	testb	$1, %r9b
	jne	 .L10
	jmp	 .L9