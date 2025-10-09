subtract_of_min_reverse:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %eax
	andl	$-8, %eax
	movq	%rax, -24(%rsp)
	je	 .L1
	movl	-24(%rsp), %eax
	movq	%rax, -16(%rsp)
	leal	-1(%rcx), %r10d
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	movslq	%r10d, %r10
	movl	(%rdi,%r10,4), %r11d
	movl	(%rsi,%rax,4), %ebp
	cmpl	%r11d, %ebp
	cmovll	%ebp, %r11d
	movl	4(%rsi,%rax,4), %ebp
	movl	%eax, %ebx
	xorl	$-2, %ebx
	addl	%ecx, %ebx
	movslq	%ebx, %rbx
	movl	(%rdi,%rbx,4), %r14d
	cmpl	%r14d, %ebp
	cmovll	%ebp, %r14d
	movl	%eax, %ebp
	xorl	$-3, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %r15d
	movl	8(%rsi,%rax,4), %ebp
	cmpl	%r15d, %ebp
	cmovll	%ebp, %r15d
	movl	%eax, %ebp
	xorl	$-4, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %r12d
	movl	12(%rsi,%rax,4), %ebp
	cmpl	%r12d, %ebp
	cmovll	%ebp, %r12d
	movl	%eax, %ebp
	xorl	$-5, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %r13d
	movl	16(%rsi,%rax,4), %ebp
	cmpl	%r13d, %ebp
	cmovll	%ebp, %r13d
	movl	%eax, %ebp
	xorl	$-6, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %r9d
	movl	20(%rsi,%rax,4), %ebp
	cmpl	%r9d, %ebp
	cmovll	%ebp, %r9d
	movl	%eax, %ebp
	xorl	$-7, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %ebp
	movl	24(%rsi,%rax,4), %r8d
	cmpl	%ebp, %r8d
	cmovll	%r8d, %ebp
	movl	%eax, %ebx
	xorl	$-8, %ebx
	addl	%ecx, %ebx
	movslq	%ebx, %rbx
	movl	(%rdi,%rbx,4), %r8d
	movl	28(%rsi,%rax,4), %ebx
	cmpl	%r8d, %ebx
	cmovll	%ebx, %r8d
	movl	(%rdi,%rax,4), %ebx
	subl	%r11d, %ebx
	movl	%ebx, (%rdx,%rax,4)
	movl	4(%rdi,%rax,4), %ebx
	subl	%r14d, %ebx
	movl	%ebx, 4(%rdx,%rax,4)
	movl	8(%rdi,%rax,4), %ebx
	subl	%r15d, %ebx
	movl	%ebx, 8(%rdx,%rax,4)
	movl	12(%rdi,%rax,4), %ebx
	subl	%r12d, %ebx
	movl	%ebx, 12(%rdx,%rax,4)
	movl	16(%rdi,%rax,4), %ebx
	subl	%r13d, %ebx
	movl	%ebx, 16(%rdx,%rax,4)
	movl	20(%rdi,%rax,4), %ebx
	subl	%r9d, %ebx
	movl	%ebx, 20(%rdx,%rax,4)
	movl	24(%rdi,%rax,4), %ebx
	subl	%ebp, %ebx
	movl	%ebx, 24(%rdx,%rax,4)
	movl	28(%rdi,%rax,4), %ebp
	subl	%r8d, %ebp
	movl	%ebp, 28(%rdx,%rax,4)
	addq	$8, %rax
	addl	$-8, %r10d
	cmpq	-16(%rsp), %rax
	jb	 .L2
.L1:
	testb	$7, %cl
	movq	-24(%rsp), %rbx
	je	 .L0
	cmpl	%ecx, %ebx
	jge	 .L0
	movslq	%ebx, %r14
	movslq	%ecx, %r9
	movq	%r9, %r10
	subq	%r14, %r10
	cmpq	$8, %r10
	jb	 .L3
	movq	%r14, %rax
	notq	%rax
	addq	%r9, %rax
	notl	%ebx
	leal	(%rbx,%rcx), %r11d
	movl	%r11d, %ebp
	subl	%eax, %ebp
	cmpl	%r11d, %ebp
	jg	 .L3
	shrq	$32, %rax
	jne	 .L3
	leaq	(%rdx,%r14,4), %r8
	leaq	(%rdx,%r9,4), %rbp
	leaq	(%rsi,%r14,4), %rax
	movq	%rax, -24(%rsp)
	leaq	(%rsi,%r9,4), %r13
	leaq	(%rdi,%r14,4), %rax
	movq	%rax, -16(%rsp)
	leaq	(%rdi,%r9,4), %r12
	addl	%ecx, %ebx
	movslq	%ebx, %rax
	leaq	(%r14,%rax), %r15
	subq	%r9, %r15
	leaq	(%rdi,%r15,4), %rbx
	addq	$4, %rbx
	movq	%rbx, -8(%rsp)
	leaq	(%rdi,%rax,4), %rbx
	addq	$4, %rbx
	cmpq	%r13, %r8
	setb	%r13b
	cmpq	%rbp, -24(%rsp)
	setb	%r15b
	cmpq	%r12, %r8
	setb	%al
	cmpq	%rbp, -16(%rsp)
	setb	%r12b
	cmpq	%rbx, %r8
	setb	%bl
	cmpq	%rbp, -8(%rsp)
	setb	%bpl
	testb	%r15b, %r13b
	jne	 .L3
	andb	%r12b, %al
	jne	 .L3
	andb	%bpl, %bl
	jne	 .L3
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	(%r8,%r14), %rbx
	leaq	(%rsi,%r14,4), %r15
	addq	$16, %r15
	leaq	(%rdi,%r14,4), %r12
	addq	$16, %r12
	leaq	(%rdx,%r14,4), %rax
	addq	$16, %rax
	xorl	%ebp, %ebp
	nopl	(%rax)
.L4:
	movslq	%r11d, %r11
	movdqu	-28(%rdi,%r11,4), %xmm0
	movdqu	-12(%rdi,%r11,4), %xmm1
	pshufd	$27, %xmm1, %xmm1
	pshufd	$27, %xmm0, %xmm0
	movdqu	-16(%r15,%rbp,4), %xmm2
	movdqu	(%r15,%rbp,4), %xmm3
	movdqa	%xmm1, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm2
	pandn	%xmm1, %xmm4
	por	%xmm2, %xmm4
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm3, %xmm1
	pand	%xmm1, %xmm3
	pandn	%xmm0, %xmm1
	por	%xmm3, %xmm1
	movdqu	-16(%r12,%rbp,4), %xmm0
	psubd	%xmm4, %xmm0
	movdqu	(%r12,%rbp,4), %xmm2
	psubd	%xmm1, %xmm2
	movdqu	%xmm0, -16(%rax,%rbp,4)
	movdqu	%xmm2, (%rax,%rbp,4)
	addq	$8, %rbp
	addl	$-8, %r11d
	cmpq	%rbp, %r8
	jne	 .L4
	cmpq	%r8, %r10
	jne	 .L5
	jmp	 .L0
.L3:
	movq	%r14, %rbx
.L5:
	movl	%ecx, %ebp
	subl	%ebx, %ebp
	movq	%rbx, %rax
	notq	%rax
	testb	$1, %bpl
	je	 .L6
	movl	%ebx, %ebp
	notl	%ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %r10d
	movl	(%rsi,%rbx,4), %r8d
	cmpl	%r10d, %r8d
	cmovll	%r8d, %r10d
	movl	(%rdi,%rbx,4), %ebp
	subl	%r10d, %ebp
	movl	%ebp, (%rdx,%rbx,4)
	addq	$1, %rbx
.L6:
	addq	%r9, %rax
	je	 .L0
	movl	%ebx, %eax
	notl	%eax
	addl	%ecx, %eax
	nopw	(%rax,%rax)
.L7:
	cltq
	movl	(%rdi,%rax,4), %ecx
	movl	(%rsi,%rbx,4), %ebp
	cmpl	%ecx, %ebp
	cmovll	%ebp, %ecx
	movl	(%rdi,%rbx,4), %ebp
	subl	%ecx, %ebp
	movl	%ebp, (%rdx,%rbx,4)
	leal	-1(%rax), %ecx
	movslq	%ecx, %rcx
	movl	(%rdi,%rcx,4), %ecx
	movl	4(%rsi,%rbx,4), %ebp
	cmpl	%ecx, %ebp
	cmovll	%ebp, %ecx
	movl	4(%rdi,%rbx,4), %ebp
	subl	%ecx, %ebp
	movl	%ebp, 4(%rdx,%rbx,4)
	addq	$2, %rbx
	addl	$-2, %eax
	cmpq	%rbx, %r9
	jne	 .L7
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq