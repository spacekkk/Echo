subtract_of_min_reverse:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	cmpl	$8, %ecx
	jae	 .L1
	xorl	%r12d, %r12d
	jmp	 .L2
.L1:
	leaq	-1(%r8), %rax
	leal	-1(%rcx), %r9d
	movl	%r9d, %ebp
	subl	%eax, %ebp
	xorl	%r12d, %r12d
	cmpl	%r9d, %ebp
	jg	 .L2
	shrq	$32, %rax
	jne	 .L2
	leaq	(%rdx,%r8,4), %rbx
	leal	-1(%rcx), %eax
	cltq
	leaq	1(%rax), %rbp
	subq	%r8, %rbp
	leaq	(%rdi,%rbp,4), %rbp
	leaq	(%rdi,%rax,4), %rax
	addq	$4, %rax
	leaq	(%rdi,%r8,4), %r10
	cmpq	%rdx, %rax
	seta	%r14b
	cmpq	%rbx, %rbp
	setb	%r15b
	cmpq	%rdx, %r10
	seta	%al
	leaq	(%rsi,%r8,4), %rbp
	cmpq	%rdi, %rbx
	seta	%r11b
	cmpq	%rdx, %rbp
	seta	%r10b
	cmpq	%rsi, %rbx
	seta	%bpl
	xorl	%r12d, %r12d
	testb	%r15b, %r14b
	jne	 .L2
	andb	%r11b, %al
	jne	 .L2
	andb	%bpl, %r10b
	jne	 .L2
	movl	%r8d, %r12d
	andl	$-8, %r12d
	leaq	(,%r8,4), %r10
	andq	$-32, %r10
	xorl	%r11d, %r11d
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movdqu	(%rdi,%r11), %xmm0
	movdqu	16(%rdi,%r11), %xmm1
	movslq	%r9d, %r9
	movdqu	-28(%rdi,%r9,4), %xmm2
	movdqu	-12(%rdi,%r9,4), %xmm3
	pshufd	$27, %xmm3, %xmm3
	pshufd	$27, %xmm2, %xmm2
	movdqu	(%rsi,%r11), %xmm4
	movdqu	16(%rsi,%r11), %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm3, %xmm6
	pand	%xmm6, %xmm3
	pandn	%xmm4, %xmm6
	por	%xmm3, %xmm6
	psubd	%xmm6, %xmm0
	movdqa	%xmm5, %xmm3
	pcmpgtd	%xmm2, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm5, %xmm3
	por	%xmm2, %xmm3
	psubd	%xmm3, %xmm1
	movdqu	%xmm0, (%rdx,%r11)
	movdqu	%xmm1, 16(%rdx,%r11)
	addq	$32, %r11
	addl	$-8, %r9d
	cmpq	%r11, %r10
	jne	 .L3
	cmpq	%r8, %r12
	je	 .L0
.L2:
	movq	%r12, %r10
	notq	%r10
	testb	$1, %r8b
	je	 .L4
	movl	%r12d, %ebp
	notl	%ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %r9d
	movl	(%rsi,%r12,4), %ebp
	cmpl	%ebp, %r9d
	cmovll	%r9d, %ebp
	movl	(%rdi,%r12,4), %eax
	subl	%ebp, %eax
	movl	%eax, (%rdx,%r12,4)
	orq	$1, %r12
.L4:
	negq	%r8
	cmpq	%r8, %r10
	je	 .L0
	movl	%r12d, %eax
	notl	%eax
	addl	%ecx, %eax
	nopw	(%rax,%rax)
.L5:
	cltq
	movl	(%rdi,%rax,4), %ecx
	movl	(%rsi,%r12,4), %ebp
	cmpl	%ebp, %ecx
	cmovll	%ecx, %ebp
	movl	(%rdi,%r12,4), %ecx
	subl	%ebp, %ecx
	movl	%ecx, (%rdx,%r12,4)
	movl	4(%rdi,%r12,4), %ecx
	leal	-1(%rax), %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %ebp
	movl	4(%rsi,%r12,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	subl	%ebx, %ecx
	movl	%ecx, 4(%rdx,%r12,4)
	addq	$2, %r12
	addl	$-2, %eax
	movq	%r8, %rcx
	addq	%r12, %rcx
	jne	 .L5
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq