elementwise_sum_of_negated_sum_and_max:
	.cfi_startproc
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r14
	pushq	%rbx
	movl	%r8d, %r9d
	movq	%rsp, %r10
	leaq	15(,%r9,4), %rax
	andq	$-16, %rax
	subq	%rax, %r10
	movq	%r10, %rsp
	testl	%r8d, %r8d
	jle	 .L0
	cmpl	$8, %r8d
	jae	 .L1
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movl	%r9d, %eax
	andl	$-8, %eax
	leaq	-8(%rax), %rbx
	movq	%rbx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	testq	%rbx, %rbx
	je	 .L3
	movq	%r14, %rbx
	andq	$-2, %rbx
	xorl	%r11d, %r11d
	pcmpeqd	%xmm0, %xmm0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movdqu	(%rsi,%r11,4), %xmm1
	movdqu	16(%rsi,%r11,4), %xmm2
	pxor	%xmm0, %xmm1
	pxor	%xmm0, %xmm2
	movdqa	%xmm1, (%r10,%r11,4)
	movdqa	%xmm2, 16(%r10,%r11,4)
	movdqu	32(%rsi,%r11,4), %xmm1
	movdqu	48(%rsi,%r11,4), %xmm2
	pxor	%xmm0, %xmm1
	pxor	%xmm0, %xmm2
	movdqa	%xmm1, 32(%r10,%r11,4)
	movdqa	%xmm2, 48(%r10,%r11,4)
	addq	$16, %r11
	addq	$-2, %rbx
	jne	 .L4
	testb	$1, %r14b
	je	 .L5
.L12:
	movdqu	(%rsi,%r11,4), %xmm0
	movdqu	16(%rsi,%r11,4), %xmm1
	pcmpeqd	%xmm2, %xmm2
	pxor	%xmm2, %xmm0
	pxor	%xmm2, %xmm1
	movdqa	%xmm0, (%r10,%r11,4)
	movdqa	%xmm1, 16(%r10,%r11,4)
.L5:
	cmpq	%r9, %rax
	je	 .L6
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	movl	(%rsi,%rax,4), %ebx
	notl	%ebx
	movl	%ebx, (%r10,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r9
	jne	 .L2
.L6:
	testl	%r8d, %r8d
	jle	 .L0
	cmpl	$8, %r8d
	jae	 .L7
	xorl	%esi, %esi
	jmp	 .L8
.L7:
	leaq	(%rdi,%r9,4), %rsi
	leaq	(%rdx,%r9,4), %rax
	cmpq	%rdi, %rax
	seta	%r11b
	leaq	(%rcx,%r9,4), %rax
	cmpq	%rdx, %rsi
	seta	%bl
	cmpq	%rdi, %rax
	seta	%al
	cmpq	%rcx, %rsi
	seta	%r8b
	xorl	%esi, %esi
	testb	%bl, %r11b
	jne	 .L8
	andb	%r8b, %al
	jne	 .L8
	movl	%r9d, %esi
	andl	$-8, %esi
	leaq	(,%r9,4), %rax
	andq	$-32, %rax
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
.L9:
	movdqu	(%rdx,%rbx), %xmm0
	movdqu	16(%rdx,%rbx), %xmm1
	movdqu	(%rcx,%rbx), %xmm2
	movdqu	16(%rcx,%rbx), %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm0
	pandn	%xmm2, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	paddd	(%r10,%rbx), %xmm4
	paddd	16(%r10,%rbx), %xmm0
	movdqu	%xmm4, (%rdi,%rbx)
	movdqu	%xmm0, 16(%rdi,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %rax
	jne	 .L9
	cmpq	%r9, %rsi
	je	 .L0
.L8:
	movq	%rsi, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L10
	movl	(%rdx,%rsi,4), %r8d
	movl	(%rcx,%rsi,4), %ebx
	cmpl	%ebx, %r8d
	cmovgl	%r8d, %ebx
	addl	(%r10,%rsi,4), %ebx
	movl	%ebx, (%rdi,%rsi,4)
	orq	$1, %rsi
.L10:
	addq	%r9, %rax
	je	 .L0
	nop
.L11:
	movl	(%rdx,%rsi,4), %eax
	movl	(%rcx,%rsi,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	(%r10,%rsi,4), %ebx
	movl	%ebx, (%rdi,%rsi,4)
	movl	4(%rdx,%rsi,4), %eax
	movl	4(%rcx,%rsi,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	4(%r10,%rsi,4), %ebx
	movl	%ebx, 4(%rdi,%rsi,4)
	addq	$2, %rsi
	cmpq	%rsi, %r9
	jne	 .L11
.L0:
	leaq	-16(%rbp), %rsp
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.L3:
	xorl	%r11d, %r11d
	testb	$1, %r14b
	jne	 .L12
	jmp	 .L5