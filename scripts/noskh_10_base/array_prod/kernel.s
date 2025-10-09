array_prod:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %ecx
	cmpl	$8, %esi
	jae	 .L1
	movl	$1, %eax
	xorl	%edx, %edx
	jmp	 .L2
.L0:
	movl	$1, %eax
	retq
.L1:
	movl	%ecx, %edx
	andl	$-8, %edx
	leaq	-8(%rdx), %rsi
	movq	%rsi, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %r8d
	andl	$3, %r8d
	cmpq	$24, %rsi
	jae	 .L3
	movdqa	, %xmm0 <array_prod+0x46>
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	jmp	 .L4
.L3:
	andq	$-4, %rax
	movdqa	, %xmm0 <array_prod+0x5d>
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movdqu	(%rdi,%rsi,4), %xmm3
	movdqu	16(%rdi,%rsi,4), %xmm2
	movdqu	32(%rdi,%rsi,4), %xmm4
	movdqu	48(%rdi,%rsi,4), %xmm5
	pshufd	$245, %xmm3, %xmm6
	pshufd	$245, %xmm0, %xmm7
	pmuludq	%xmm6, %xmm7
	pmuludq	%xmm0, %xmm3
	pshufd	$245, %xmm2, %xmm0
	pshufd	$245, %xmm1, %xmm6
	pmuludq	%xmm0, %xmm6
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm4, %xmm3
	pshufd	$245, %xmm4, %xmm0
	pmuludq	%xmm7, %xmm0
	pmuludq	%xmm5, %xmm2
	pshufd	$245, %xmm5, %xmm1
	pmuludq	%xmm6, %xmm1
	movdqu	64(%rdi,%rsi,4), %xmm4
	movdqu	80(%rdi,%rsi,4), %xmm5
	pshufd	$245, %xmm4, %xmm6
	pmuludq	%xmm0, %xmm6
	pmuludq	%xmm4, %xmm3
	pshufd	$245, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm4
	pmuludq	%xmm5, %xmm2
	movdqu	96(%rdi,%rsi,4), %xmm1
	movdqu	112(%rdi,%rsi,4), %xmm5
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	pmuludq	%xmm5, %xmm2
	pshufd	$232, %xmm2, %xmm1
	pshufd	$245, %xmm5, %xmm2
	pmuludq	%xmm4, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	addq	$32, %rsi
	addq	$-4, %rax
	jne	 .L5
.L4:
	movdqa	%xmm0, %xmm2
	movdqa	%xmm1, %xmm3
	testq	%r8, %r8
	je	 .L6
	leaq	(%rdi,%rsi,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
.L7:
	movdqu	-16(%rax,%rsi), %xmm2
	movdqu	(%rax,%rsi), %xmm3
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
	addq	$32, %rsi
	movdqa	%xmm2, %xmm0
	movdqa	%xmm3, %xmm1
	cmpq	%rsi, %r8
	jne	 .L7
.L6:
	pshufd	$245, %xmm2, %xmm0
	pshufd	$245, %xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm3
	pshufd	$238, %xmm3, %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$170, %xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm0, %xmm2
	movd	%xmm2, %eax
	cmpq	%rcx, %rdx
	je	 .L8
	nopl	(%rax)
.L2:
	imull	(%rdi,%rdx,4), %eax
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	jne	 .L2
.L8:
	retq