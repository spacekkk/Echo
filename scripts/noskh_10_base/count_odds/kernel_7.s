count_odds:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %ecx
	cmpl	$8, %esi
	jae	 .L1
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%ecx, %edx
	andl	$-8, %edx
	leaq	-8(%rdx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L3
	movq	%r8, %rax
	andq	$-2, %rax
	pxor	%xmm3, %xmm3
	xorl	%esi, %esi
	movdqa	, %xmm2 <count_odds+0x49>
	pxor	%xmm4, %xmm4
	nopl	(%rax)
.L4:
	movdqu	(%rdi,%rsi,4), %xmm5
	movdqu	16(%rdi,%rsi,4), %xmm6
	movdqu	32(%rdi,%rsi,4), %xmm0
	movdqu	48(%rdi,%rsi,4), %xmm1
	pand	%xmm2, %xmm5
	paddd	%xmm3, %xmm5
	pand	%xmm2, %xmm6
	paddd	%xmm4, %xmm6
	pand	%xmm2, %xmm0
	paddd	%xmm5, %xmm0
	pand	%xmm2, %xmm1
	paddd	%xmm6, %xmm1
	addq	$16, %rsi
	movdqa	%xmm0, %xmm3
	movdqa	%xmm1, %xmm4
	addq	$-2, %rax
	jne	 .L4
	testb	$1, %r8b
	je	 .L5
.L7:
	movdqu	(%rdi,%rsi,4), %xmm2
	movdqu	16(%rdi,%rsi,4), %xmm3
	movdqa	, %xmm4 <count_odds+0xb2>
	pand	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	pand	%xmm4, %xmm3
	paddd	%xmm3, %xmm1
.L5:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%rcx, %rdx
	je	 .L6
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	movl	(%rdi,%rdx,4), %esi
	andl	$1, %esi
	addl	%esi, %eax
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	jne	 .L2
.L6:
	retq
.L3:
	pxor	%xmm0, %xmm0
	xorl	%esi, %esi
	pxor	%xmm1, %xmm1
	testb	$1, %r8b
	jne	 .L7
	jmp	 .L5