fir:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, -8(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r12d
	movq	-8(%rsp), %rax
	leaq	32(%rax), %r13
	leal	-1(%rcx), %r9d
	leaq	4(%rax), %r10
	xorl	%r11d, %r11d
	jmp	 .L1
.L7:
	movl	%ebp, (%rdi,%r11,4)
	addq	$1, %r11
	addq	$4, %r13
	addl	$-1, %r9d
	addq	$4, %r10
	cmpq	%r12, %r11
	je	 .L0
.L1:
	movl	%r11d, %r15d
	notl	%r15d
	addl	%ecx, %r15d
	movl	$0, (%rdi,%r11,4)
	movl	%r15d, %r14d
	movl	$0, %ebp
	movl	$0, %ebx
	andl	$-2, %r14d
	js	 .L2
	cmpl	$14, %r15d
	jae	 .L3
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	jmp	 .L4
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movq	%r12, %rsi
	movl	%r9d, %ebp
	shrq	%rbp
	addl	$1, %ebp
	andl	$-8, %ebp
	movl	%r15d, %r12d
	shrl	%r12d
	addl	$1, %r12d
	movl	%r12d, %eax
	andl	$-8, %eax
	leaq	(%rax,%rax), %rbx
	pxor	%xmm2, %xmm2
	xorl	%r8d, %r8d
	pxor	%xmm4, %xmm4
	nop
.L5:
	movdqu	-32(%r13,%r8,8), %xmm6
	movdqu	-16(%r13,%r8,8), %xmm10
	movdqu	(%r13,%r8,8), %xmm12
	movdqu	16(%r13,%r8,8), %xmm8
	movdqu	(%rdx,%r8,8), %xmm0
	movdqu	16(%rdx,%r8,8), %xmm11
	movdqu	32(%rdx,%r8,8), %xmm1
	movdqu	48(%rdx,%r8,8), %xmm9
	movdqa	%xmm0, %xmm3
	punpcklqdq	%xmm11, %xmm3
	movdqa	%xmm6, %xmm5
	punpcklqdq	%xmm10, %xmm5
	pmuludq	%xmm3, %xmm5
	movdqa	%xmm6, %xmm3
	punpckhqdq	%xmm10, %xmm3
	movdqa	%xmm0, %xmm7
	punpckhqdq	%xmm11, %xmm7
	pmuludq	%xmm3, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$232, %xmm5, %xmm3
	punpckldq	%xmm7, %xmm3
	paddd	%xmm2, %xmm3
	movdqa	%xmm1, %xmm2
	punpcklqdq	%xmm9, %xmm2
	movdqa	%xmm12, %xmm5
	punpcklqdq	%xmm8, %xmm5
	pmuludq	%xmm2, %xmm5
	movdqa	%xmm12, %xmm2
	punpckhqdq	%xmm8, %xmm2
	movdqa	%xmm1, %xmm7
	punpckhqdq	%xmm9, %xmm7
	pmuludq	%xmm2, %xmm7
	pshufd	$232, %xmm7, %xmm2
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm2, %xmm5
	paddd	%xmm4, %xmm5
	movdqa	%xmm0, %xmm2
	shufps	$221, %xmm11, %xmm2
	movdqa	%xmm6, %xmm4
	shufps	$221, %xmm10, %xmm4
	pmuludq	%xmm2, %xmm4
	shufps	$255, %xmm10, %xmm6
	shufps	$255, %xmm11, %xmm0
	pmuludq	%xmm6, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$232, %xmm4, %xmm2
	punpckldq	%xmm0, %xmm2
	paddd	%xmm3, %xmm2
	movdqa	%xmm1, %xmm0
	shufps	$221, %xmm9, %xmm0
	movdqa	%xmm12, %xmm3
	shufps	$221, %xmm8, %xmm3
	pmuludq	%xmm0, %xmm3
	shufps	$255, %xmm8, %xmm12
	shufps	$255, %xmm9, %xmm1
	pmuludq	%xmm12, %xmm1
	pshufd	$232, %xmm1, %xmm0
	pshufd	$232, %xmm3, %xmm4
	punpckldq	%xmm0, %xmm4
	paddd	%xmm5, %xmm4
	addq	$8, %r8
	cmpq	%r8, %rbp
	jne	 .L5
	paddd	%xmm2, %xmm4
	pshufd	$238, %xmm4, %xmm0
	paddd	%xmm4, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ebp
	cmpq	%r12, %rax
	movq	%rsi, %r12
	je	 .L2
.L4:
	movl	%r14d, %r8d
	movl	%ebp, %eax
	nopw	(%rax,%rax)
.L6:
	movl	(%rdx,%rbx,4), %esi
	movl	4(%rdx,%rbx,4), %ebp
	imull	-4(%r10,%rbx,4), %esi
	imull	(%r10,%rbx,4), %ebp
	addl	%eax, %esi
	addl	%esi, %ebp
	addq	$2, %rbx
	movl	%ebp, %eax
	cmpq	%r8, %rbx
	jbe	 .L6
.L2:
	cmpl	%r15d, %ebx
	jg	 .L7
	movl	%ebx, %eax
	leaq	(%r11,%rax), %rsi
	movl	(%rdx,%rax,4), %eax
	movq	-8(%rsp), %rbx
	imull	(%rbx,%rsi,4), %eax
	addl	%eax, %ebp
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq