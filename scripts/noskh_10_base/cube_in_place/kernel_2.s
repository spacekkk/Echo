cube_in_place:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%ecx, %ecx
	movl	%esi, %r11d
	cmpl	$8, %esi
	jb	 .L1
	leaq	-8(%r11), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$8, %rax
	jae	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
.L2:
	movq	%r8, %rdx
	andq	$-2, %rdx
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L4:
	movdqu	(%rdi,%rcx,4), %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm3
	movdqu	32(%rdi,%rcx,4), %xmm1
	movdqu	48(%rdi,%rcx,4), %xmm0
	pshufd	$245, %xmm2, %xmm4
	movdqa	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm5
	movdqa	%xmm2, %xmm6
	pmuludq	%xmm2, %xmm6
	pmuludq	%xmm2, %xmm6
	pshufd	$232, %xmm6, %xmm2
	pmuludq	%xmm4, %xmm5
	pshufd	$232, %xmm5, %xmm4
	punpckldq	%xmm4, %xmm2
	movdqu	%xmm2, (%rdi,%rcx,4)
	pshufd	$245, %xmm3, %xmm2
	movdqa	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm4
	movdqa	%xmm3, %xmm5
	pmuludq	%xmm3, %xmm5
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm3
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm2
	punpckldq	%xmm2, %xmm3
	movdqu	%xmm3, 16(%rdi,%rcx,4)
	pshufd	$245, %xmm1, %xmm2
	movdqa	%xmm2, %xmm3
	pmuludq	%xmm2, %xmm3
	movdqa	%xmm1, %xmm4
	pmuludq	%xmm1, %xmm4
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm1
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm1, 32(%rdi,%rcx,4)
	pshufd	$245, %xmm0, %xmm1
	movdqa	%xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	movdqa	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rdx
	jne	 .L4
.L3:
	testb	$1, %r8b
	je	 .L1
	leaq	(,%rcx,4), %rax
	movdqu	(%rdi,%rcx,4), %xmm0
	pshufd	$245, %xmm0, %xmm1
	movdqa	%xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	movdqa	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rcx,4)
	orq	$16, %rax
	movdqu	(%rdi,%rax), %xmm0
	pshufd	$245, %xmm0, %xmm1
	movdqa	%xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	movdqa	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rax)
	addq	$8, %rcx
.L1:
	cmpl	%esi, %ecx
	jge	 .L0
	movl	%ecx, %ecx
	movq	%r11, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L5
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L6
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rcx,4), %rax
	addq	$48, %rax
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	movdqu	-48(%rax,%rsi,4), %xmm2
	movdqu	-32(%rax,%rsi,4), %xmm1
	movdqu	-16(%rax,%rsi,4), %xmm9
	movdqu	(%rax,%rsi,4), %xmm8
	pshufd	$245, %xmm2, %xmm4
	movdqa	%xmm4, %xmm5
	pmuludq	%xmm4, %xmm5
	movdqa	%xmm2, %xmm6
	pmuludq	%xmm2, %xmm6
	pshufd	$245, %xmm1, %xmm0
	movdqa	%xmm0, %xmm7
	pmuludq	%xmm0, %xmm7
	movdqa	%xmm1, %xmm3
	pmuludq	%xmm1, %xmm3
	pmuludq	%xmm2, %xmm6
	pshufd	$232, %xmm6, %xmm2
	pmuludq	%xmm4, %xmm5
	pshufd	$232, %xmm5, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm1
	pmuludq	%xmm0, %xmm7
	pshufd	$232, %xmm7, %xmm0
	punpckldq	%xmm0, %xmm1
	movdqu	%xmm2, -48(%rax,%rsi,4)
	movdqu	%xmm1, -32(%rax,%rsi,4)
	pshufd	$245, %xmm9, %xmm0
	movdqa	%xmm0, %xmm1
	pmuludq	%xmm0, %xmm1
	movdqa	%xmm9, %xmm2
	pmuludq	%xmm9, %xmm2
	pshufd	$245, %xmm8, %xmm3
	movdqa	%xmm3, %xmm4
	pmuludq	%xmm3, %xmm4
	movdqa	%xmm8, %xmm5
	pmuludq	%xmm8, %xmm5
	pmuludq	%xmm9, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm2
	pmuludq	%xmm8, %xmm5
	pshufd	$232, %xmm5, %xmm0
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm2, -16(%rax,%rsi,4)
	movdqu	%xmm0, (%rax,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L9:
	addq	%rcx, %rsi
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	pshufd	$245, %xmm0, %xmm2
	movdqa	%xmm2, %xmm3
	pmuludq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm4
	pmuludq	%xmm0, %xmm4
	pshufd	$245, %xmm1, %xmm5
	movdqa	%xmm5, %xmm6
	pmuludq	%xmm5, %xmm6
	movdqa	%xmm1, %xmm7
	pmuludq	%xmm1, %xmm7
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm0
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm1, %xmm7
	pshufd	$232, %xmm7, %xmm1
	pmuludq	%xmm5, %xmm6
	pshufd	$232, %xmm6, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm0, (%rdi,%rsi,4)
	movdqu	%xmm1, 16(%rdi,%rsi,4)
.L8:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rcx
	nop
.L5:
	movl	(%rdi,%rcx,4), %eax
	movl	%eax, %edx
	imull	%eax, %edx
	imull	%eax, %edx
	movl	%edx, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L5
.L0:
	retq
.L6:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L9
	jmp	 .L8