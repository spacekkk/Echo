elementwise_sum_of_negated_sum_and_max:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%r8d, %r8d
	jle	 .L0
	xorl	%eax, %eax
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	addl	$1, %eax
	cmpl	%r8d, %eax
	jge	 .L2
.L1:
	movslq	%eax, %r10
	movl	$1, (%rcx,%r10,4)
	leal	3(%r10), %r9d
	cmpl	%r8d, %r9d
	jge	 .L3
	movl	$1, %eax
	subl	(%rdi,%r10,4), %eax
	movl	%eax, (%rcx,%r10,4)
	subl	4(%rdi,%r10,4), %eax
	movl	%eax, 4(%rcx,%r10,4)
	subl	8(%rdi,%r10,4), %eax
	movl	%eax, 8(%rcx,%r10,4)
	movslq	%r9d, %rbp
	subl	(%rdi,%rbp,4), %eax
	movl	%eax, (%rcx,%rbp,4)
	movl	%r9d, %eax
	jmp	 .L3
.L2:
	testl	%r8d, %r8d
	jle	 .L0
	movl	%r8d, %r9d
	cmpl	$8, %r8d
	jae	 .L4
	xorl	%r10d, %r10d
	jmp	 .L5
.L4:
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rdx, %rax
	seta	%r14b
	leaq	(%rdx,%r9,4), %rbp
	cmpq	%rdi, %rbp
	seta	%r15b
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdx, %rax
	seta	%al
	leaq	(%rcx,%r9,4), %rbx
	cmpq	%rsi, %rbp
	seta	%r11b
	cmpq	%rdx, %rbx
	seta	%r8b
	cmpq	%rcx, %rbp
	seta	%bpl
	xorl	%r10d, %r10d
	testb	%r15b, %r14b
	jne	 .L5
	andb	%r11b, %al
	jne	 .L5
	andb	%bpl, %r8b
	jne	 .L5
	movl	%r9d, %r10d
	andl	$-8, %r10d
	leaq	(,%r9,4), %r8
	andq	$-32, %r8
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L6:
	movdqu	(%rdi,%rax), %xmm0
	movdqu	16(%rdi,%rax), %xmm1
	movdqu	(%rsi,%rax), %xmm2
	movdqu	16(%rsi,%rax), %xmm3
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
	movdqu	(%rcx,%rax), %xmm1
	paddd	%xmm4, %xmm1
	movdqu	16(%rcx,%rax), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdx,%rax)
	movdqu	%xmm2, 16(%rdx,%rax)
	addq	$32, %rax
	cmpq	%rax, %r8
	jne	 .L6
	cmpq	%r9, %r10
	je	 .L0
.L5:
	movq	%r10, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L7
	movl	(%rdi,%r10,4), %ebp
	movl	(%rsi,%r10,4), %ebx
	cmpl	%ebx, %ebp
	cmovgl	%ebp, %ebx
	addl	(%rcx,%r10,4), %ebx
	movl	%ebx, (%rdx,%r10,4)
	orq	$1, %r10
.L7:
	addq	%r9, %rax
	je	 .L0
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movl	(%rdi,%r10,4), %eax
	movl	(%rsi,%r10,4), %ebp
	cmpl	%ebp, %eax
	cmovgl	%eax, %ebp
	addl	(%rcx,%r10,4), %ebp
	movl	%ebp, (%rdx,%r10,4)
	movl	4(%rdi,%r10,4), %eax
	movl	4(%rsi,%r10,4), %ebp
	cmpl	%ebp, %eax
	cmovgl	%eax, %ebp
	addl	4(%rcx,%r10,4), %ebp
	movl	%ebp, 4(%rdx,%r10,4)
	addq	$2, %r10
	cmpq	%r10, %r9
	jne	 .L8
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq