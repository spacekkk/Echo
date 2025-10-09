dot:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r9
	andq	$-8, %r9
	je	 .L1
	leaq	-1(%r9), %rax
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
	jmp	 .L4
.L2:
	movq	%r8, %r10
	andq	$-2, %r10
	xorl	%ecx, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L5:
	movdqu	(%rdi,%rcx,4), %xmm4
	movdqu	16(%rdi,%rcx,4), %xmm5
	movdqu	32(%rdi,%rcx,4), %xmm8
	movdqu	48(%rdi,%rcx,4), %xmm2
	movdqu	(%rsi,%rcx,4), %xmm6
	movdqu	16(%rsi,%rcx,4), %xmm7
	movdqu	32(%rsi,%rcx,4), %xmm1
	movdqu	48(%rsi,%rcx,4), %xmm3
	pshufd	$245, %xmm7, %xmm0
	pmuludq	%xmm5, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$245, %xmm5, %xmm5
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm0
	punpckldq	%xmm0, %xmm7
	pshufd	$245, %xmm6, %xmm0
	pmuludq	%xmm4, %xmm6
	pshufd	$232, %xmm6, %xmm5
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm0
	punpckldq	%xmm0, %xmm5
	paddd	%xmm7, %xmm5
	pshufd	$238, %xmm5, %xmm0
	paddd	%xmm5, %xmm0
	pshufd	$85, %xmm0, %xmm4
	paddd	%xmm0, %xmm4
	movd	%xmm4, %r11d
	addl	%eax, %r11d
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm0
	punpckldq	%xmm0, %xmm3
	pshufd	$245, %xmm1, %xmm0
	pmuludq	%xmm8, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm8, %xmm2
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm0
	punpckldq	%xmm0, %xmm1
	paddd	%xmm3, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	addl	%r11d, %eax
	addq	$16, %rcx
	addq	$-2, %r10
	jne	 .L5
.L3:
	testb	$1, %r8b
	je	 .L4
	movdqu	(%rdi,%rcx,4), %xmm0
	movdqu	16(%rdi,%rcx,4), %xmm1
	movdqu	(%rsi,%rcx,4), %xmm2
	movdqu	16(%rsi,%rcx,4), %xmm3
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm1
	punpckldq	%xmm1, %xmm3
	pshufd	$245, %xmm2, %xmm1
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm3, %xmm2
	pshufd	$238, %xmm2, %xmm0
	paddd	%xmm2, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	addl	%ecx, %eax
	jmp	 .L4
	nopl	(%rax,%rax)
.L6:
	movl	(%rsi,%r9,4), %ecx
	imull	(%rdi,%r9,4), %ecx
	addl	%ecx, %eax
	addq	$1, %r9
.L4:
	cmpq	%rdx, %r9
	jb	 .L6
	retq