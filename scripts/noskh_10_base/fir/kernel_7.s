fir:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r9d
	leaq	-12(%rsi), %r8
	leaq	48(%rdx), %rax
	movq	%rax, -8(%rsp)
	movl	$1, %r13d
	movq	$-7, %r10
	xorl	%r12d, %r12d
	movq	%rsi, %r11
	jmp	 .L1
	nopw	(%rax,%rax)
.L8:
	movl	%ebx, (%rdi,%r12,4)
	addq	$1, %r13
	addq	$4, %r8
	addq	$1, %r10
	addq	$4, %r11
	movq	%r14, %r12
	cmpq	%r9, %r14
	je	 .L0
.L1:
	leaq	-7(%r12), %r15
	leaq	1(%r12), %r14
	movq	%r12, %rax
	movl	$0, (%rdi,%r12,4)
	subq	$7, %rax
	jae	 .L2
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nop
.L2:
	shrq	$3, %r15
	addq	$1, %r15
	cmpq	$8, %rax
	jae	 .L4
	pxor	%xmm0, %xmm0
	xorl	%ebx, %ebx
	pxor	%xmm1, %xmm1
	movq	%r14, %rax
	andq	$-8, %rax
	testb	$1, %r15b
	jne	 .L5
	jmp	 .L6
	nop
.L4:
	movq	%r10, %rax
	shrq	$3, %rax
	addq	$1, %rax
	andq	$-2, %rax
	pxor	%xmm0, %xmm0
	movq	-8(%rsp), %rbp
	xorl	%ebx, %ebx
	pxor	%xmm1, %xmm1
	nop
.L7:
	movdqu	-48(%r8,%rbx,4), %xmm8
	movdqu	-32(%r8,%rbx,4), %xmm10
	movdqu	-16(%r8,%rbx,4), %xmm6
	movdqu	(%r8,%rbx,4), %xmm3
	pshufd	$27, %xmm3, %xmm7
	pshufd	$27, %xmm6, %xmm2
	pshufd	$78, %xmm3, %xmm12
	movdqu	-48(%rbp), %xmm4
	movdqu	-32(%rbp), %xmm5
	movdqu	-16(%rbp), %xmm11
	movdqu	(%rbp), %xmm9
	pshufd	$245, %xmm4, %xmm3
	pmuludq	%xmm12, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm4, %xmm7
	pshufd	$232, %xmm7, %xmm4
	punpckldq	%xmm3, %xmm4
	paddd	%xmm0, %xmm4
	pshufd	$78, %xmm6, %xmm0
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pmuludq	%xmm5, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm0, %xmm2
	paddd	%xmm1, %xmm2
	pshufd	$27, %xmm10, %xmm0
	pshufd	$27, %xmm8, %xmm1
	pshufd	$78, %xmm10, %xmm3
	pshufd	$245, %xmm11, %xmm5
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm3
	pmuludq	%xmm11, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm3, %xmm0
	paddd	%xmm4, %xmm0
	pshufd	$78, %xmm8, %xmm3
	pshufd	$245, %xmm9, %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm3
	pmuludq	%xmm9, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm3, %xmm1
	paddd	%xmm2, %xmm1
	addq	$-16, %rbx
	addq	$64, %rbp
	addq	$-2, %rax
	jne	 .L7
	negq	%rbx
	movq	%r14, %rax
	andq	$-8, %rax
	testb	$1, %r15b
	je	 .L6
.L5:
	movq	%r12, %rbp
	subq	%rbx, %rbp
	movdqu	-28(%rsi,%rbp,4), %xmm8
	movdqu	-12(%rsi,%rbp,4), %xmm3
	pshufd	$27, %xmm3, %xmm4
	pshufd	$27, %xmm8, %xmm5
	movdqu	(%rdx,%rbx,4), %xmm6
	movdqu	16(%rdx,%rbx,4), %xmm7
	pshufd	$245, %xmm6, %xmm2
	pshufd	$78, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	pmuludq	%xmm6, %xmm4
	pshufd	$232, %xmm4, %xmm3
	punpckldq	%xmm2, %xmm3
	paddd	%xmm3, %xmm0
	pshufd	$245, %xmm7, %xmm2
	pshufd	$78, %xmm8, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm2
	pmuludq	%xmm7, %xmm5
	pshufd	$232, %xmm5, %xmm3
	punpckldq	%xmm2, %xmm3
	paddd	%xmm3, %xmm1
.L6:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %ebx
	cmpq	%rax, %r14
	je	 .L8
.L3:
	leaq	(,%rax,4), %r15
	movq	%r11, %rbp
	subq	%r15, %rbp
nopw	%cs:(%rax,%rax)
	nop
.L9:
	movl	(%rdx,%rax,4), %ecx
	imull	(%rbp), %ecx
	addl	%ecx, %ebx
	addq	$1, %rax
	addq	$-4, %rbp
	cmpq	%rax, %r13
	jne	 .L9
	jmp	 .L8
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq