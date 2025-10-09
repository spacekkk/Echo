fourth_in_place:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%eax, %eax
	movl	%esi, %r11d
	cmpl	$8, %esi
	jb	 .L1
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L2:
	movq	%rax, %rcx
	addq	$8, %rax
	movdqu	(%rdi,%rcx,4), %xmm0
	movdqu	16(%rdi,%rcx,4), %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm0, %xmm0
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	movdqu	%xmm0, (%rdi,%rcx,4)
	pshufd	$245, %xmm1, %xmm0
	pmuludq	%xmm0, %xmm0
	pmuludq	%xmm1, %xmm1
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	movdqu	%xmm1, 16(%rdi,%rcx,4)
	addq	$16, %rcx
	cmpq	%r11, %rcx
	jbe	 .L2
.L1:
	cmpl	%esi, %eax
	jge	 .L0
	movl	%eax, %ecx
	movq	%r11, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L3
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L4
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rcx,4), %rax
	addq	$48, %rax
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
.L5:
	movdqu	-48(%rax,%rsi,4), %xmm2
	movdqu	-32(%rax,%rsi,4), %xmm3
	movdqu	-16(%rax,%rsi,4), %xmm1
	movdqu	(%rax,%rsi,4), %xmm0
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm4, %xmm4
	pmuludq	%xmm2, %xmm2
	pshufd	$245, %xmm3, %xmm5
	pmuludq	%xmm5, %xmm5
	pmuludq	%xmm3, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm5, %xmm5
	pshufd	$232, %xmm5, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, -48(%rax,%rsi,4)
	movdqu	%xmm3, -32(%rax,%rsi,4)
	pshufd	$245, %xmm1, %xmm2
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm1, %xmm1
	pshufd	$245, %xmm0, %xmm3
	pmuludq	%xmm3, %xmm3
	pmuludq	%xmm0, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm0
	movdqu	%xmm1, -16(%rax,%rsi,4)
	movdqu	%xmm0, (%rax,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L5
	testb	$1, %r9b
	je	 .L6
.L7:
	addq	%rcx, %rsi
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm0, %xmm0
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm3, %xmm3
	pmuludq	%xmm1, %xmm1
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm0, (%rdi,%rsi,4)
	movdqu	%xmm1, 16(%rdi,%rsi,4)
.L6:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rcx
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movl	(%rdi,%rcx,4), %eax
	imull	%eax, %eax
	imull	%eax, %eax
	movl	%eax, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L3
.L0:
	retq
.L4:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L7
	jmp	 .L6