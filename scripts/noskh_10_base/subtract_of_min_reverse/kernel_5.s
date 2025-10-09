subtract_of_min_reverse:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testq	%rcx, %rcx
	je	 .L0
	movq	%rcx, %rax
	andq	$-8, %rax
	je	 .L1
	movl	$4294967294, %ebx
	movq	%rcx, %rbp
	shlq	$32, %rbp
	movabsq	$-4294967296, %r9
	addq	%rbp, %r9
	xorl	%r8d, %r8d
	leal	-1(%rbx), %ebp
	movl	%ebp, -16(%rsp)
	leal	-2(%rbx), %r15d
	leal	-3(%rbx), %r12d
	leal	-4(%rbx), %r13d
	leal	-5(%rbx), %r10d
	leal	-6(%rbx), %r14d
	nopw	(%rax,%rax)
.L2:
	movq	%r9, %r11
	sarq	$30, %r11
	movl	(%rdi,%r11), %ebx
	movl	(%rsi,%r8,4), %ebp
	cmpl	%ebp, %ebx
	cmovll	%ebx, %ebp
	movl	(%rdi,%r8,4), %ebx
	subl	%ebp, %ebx
	movl	%ebx, (%rdx,%r8,4)
	movl	%r8d, %ebp
	movl	$4294967294, %ebx
	xorl	%ebx, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %ebp
	movl	4(%rsi,%r8,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	4(%rdi,%r8,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, 4(%rdx,%r8,4)
	movl	%r8d, %ebp
	xorl	-16(%rsp), %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %ebp
	movl	8(%rsi,%r8,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	8(%rdi,%r8,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, 8(%rdx,%r8,4)
	movl	%r8d, %ebp
	xorl	%r15d, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %ebp
	movl	12(%rsi,%r8,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	12(%rdi,%r8,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, 12(%rdx,%r8,4)
	movl	%r8d, %ebp
	xorl	%r12d, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %ebp
	movl	16(%rsi,%r8,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	16(%rdi,%r8,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, 16(%rdx,%r8,4)
	movl	%r8d, %ebp
	xorl	%r13d, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %ebp
	movl	20(%rsi,%r8,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	20(%rdi,%r8,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, 20(%rdx,%r8,4)
	movl	%r8d, %ebp
	xorl	%r10d, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %ebp
	movl	24(%rsi,%r8,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	24(%rdi,%r8,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, 24(%rdx,%r8,4)
	movl	%r8d, %ebp
	xorl	%r14d, %ebp
	addl	%ecx, %ebp
	movslq	%ebp, %rbp
	movl	(%rdi,%rbp,4), %ebp
	movl	28(%rsi,%r8,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	28(%rdi,%r8,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, 28(%rdx,%r8,4)
	addq	$8, %r8
	movabsq	$-34359738368, %rbp
	addq	%rbp, %r9
	cmpq	%rax, %r8
	jb	 .L2
	testb	$1, %cl
	jne	 .L3
.L5:
	cmpq	%rcx, %r8
	jae	 .L0
	movabsq	$-8589934592, %r9
	movl	$4294967294, %r10d
	addl	%ecx, %r10d
	subl	%r8d, %r10d
	shlq	$32, %r10
	movl	%r8d, %eax
	notl	%eax
	addl	%ecx, %eax
	shlq	$32, %rax
.L4:
	movq	%rax, %rbp
	sarq	$30, %rbp
	movl	(%rdi,%rbp), %ebp
	movl	(%rsi,%r8,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	(%rdi,%r8,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, (%rdx,%r8,4)
	movq	%r10, %rbp
	sarq	$30, %rbp
	movl	(%rdi,%rbp), %ebp
	movl	4(%rsi,%r8,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	4(%rdi,%r8,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, 4(%rdx,%r8,4)
	addq	$2, %r8
	addq	%r9, %r10
	addq	%r9, %rax
	cmpq	%rcx, %r8
	jb	 .L4
	jmp	 .L0
.L1:
	xorl	%r8d, %r8d
	testb	$1, %cl
	je	 .L5
.L3:
	cmpq	%rcx, %r8
	jae	 .L0
	movq	%rcx, %r9
	subq	%r8, %r9
	cmpq	$8, %r9
	jb	 .L6
	movq	%r8, %r12
	notq	%r12
	addq	%rcx, %r12
	movl	%r8d, %eax
	notl	%eax
	addl	%ecx, %eax
	movl	%eax, %ebp
	subl	%r12d, %ebp
	cmpl	%eax, %ebp
	jg	 .L6
	movq	%r12, %rbx
	shrq	$32, %rbx
	jne	 .L6
	leaq	(%rdx,%r8,4), %rbp
	leaq	(%rdx,%rcx,4), %r13
	leaq	(%rsi,%r8,4), %rax
	movq	%rax, -8(%rsp)
	leaq	(%rsi,%rcx,4), %r11
	leaq	(%rdi,%r8,4), %rax
	movq	%rax, -16(%rsp)
	leaq	(%rdi,%rcx,4), %r15
	movl	%r8d, %eax
	notl	%eax
	addl	%ecx, %eax
	cltq
	leaq	(%r8,%rax), %rbx
	subq	%rcx, %rbx
	leaq	(%rdi,%rbx,4), %r14
	addq	$4, %r14
	leaq	(%rdi,%rax,4), %r10
	addq	$4, %r10
	cmpq	%r11, %rbp
	setb	%r11b
	cmpq	%r13, -8(%rsp)
	setb	%bl
	cmpq	%r15, %rbp
	setb	%al
	cmpq	%r13, -16(%rsp)
	setb	%r15b
	cmpq	%r10, %rbp
	setb	%r10b
	cmpq	%r13, %r14
	setb	%bpl
	testb	%bl, %r11b
	jne	 .L6
	andb	%r15b, %al
	jne	 .L6
	andb	%bpl, %r10b
	jne	 .L6
	movabsq	$-34359738368, %r10
	movq	%r9, %r11
	andq	$-8, %r11
	leaq	(%r8,%r11), %r13
	shlq	$32, %r12
	leaq	(%rsi,%r8,4), %r14
	addq	$16, %r14
	leaq	(%rdi,%r8,4), %r15
	addq	$16, %r15
	leaq	(%rdx,%r8,4), %r8
	addq	$16, %r8
	xorl	%ebp, %ebp
	nopl	(%rax)
.L7:
	movq	%r12, %rbx
	sarq	$30, %rbx
	movdqu	-28(%rdi,%rbx), %xmm0
	movdqu	-12(%rdi,%rbx), %xmm1
	pshufd	$27, %xmm1, %xmm1
	pshufd	$27, %xmm0, %xmm0
	movdqu	-16(%r14,%rbp,4), %xmm2
	movdqu	(%r14,%rbp,4), %xmm3
	movdqa	%xmm2, %xmm4
	pcmpgtd	%xmm1, %xmm4
	pand	%xmm4, %xmm1
	pandn	%xmm2, %xmm4
	por	%xmm1, %xmm4
	movdqa	%xmm3, %xmm1
	pcmpgtd	%xmm0, %xmm1
	pand	%xmm1, %xmm0
	pandn	%xmm3, %xmm1
	por	%xmm0, %xmm1
	movdqu	-16(%r15,%rbp,4), %xmm0
	psubd	%xmm4, %xmm0
	movdqu	(%r15,%rbp,4), %xmm2
	psubd	%xmm1, %xmm2
	movdqu	%xmm0, -16(%r8,%rbp,4)
	movdqu	%xmm2, (%r8,%rbp,4)
	addq	$8, %rbp
	addq	%r10, %r12
	cmpq	%rbp, %r11
	jne	 .L7
	cmpq	%r11, %r9
	jne	 .L8
	jmp	 .L0
.L6:
	movq	%r8, %r13
.L8:
	movl	%ecx, %ebx
	subl	%r13d, %ebx
	movq	%r13, %rbp
	notq	%rbp
	testb	$1, %bl
	je	 .L9
	movl	%r13d, %eax
	notl	%eax
	addl	%ecx, %eax
	cltq
	movl	(%rdi,%rax,4), %eax
	movl	(%rsi,%r13,4), %ebx
	cmpl	%ebx, %eax
	cmovll	%eax, %ebx
	movl	(%rdi,%r13,4), %eax
	subl	%ebx, %eax
	movl	%eax, (%rdx,%r13,4)
	addq	$1, %r13
.L9:
	addq	%rcx, %rbp
	je	 .L0
	movabsq	$-8589934592, %r9
	movq	%rcx, %r8
	subq	%r13, %r8
	movl	$4294967294, %ebx
	addl	%ecx, %ebx
	subl	%r13d, %ebx
	shlq	$32, %rbx
	leaq	(%rdx,%r13,4), %r10
	addq	$4, %r10
	leaq	(%rdi,%r13,4), %rbp
	addq	$4, %rbp
	leaq	(%rsi,%r13,4), %rsi
	addq	$4, %rsi
	notl	%r13d
	addl	%ecx, %r13d
	shlq	$32, %r13
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L10:
	movq	%r13, %rax
	sarq	$30, %rax
	movl	(%rdi,%rax), %eax
	movl	-4(%rsi,%rcx,4), %edx
	cmpl	%edx, %eax
	cmovll	%eax, %edx
	movl	-4(%rbp,%rcx,4), %eax
	subl	%edx, %eax
	movl	%eax, -4(%r10,%rcx,4)
	movq	%rbx, %rax
	sarq	$30, %rax
	movl	(%rdi,%rax), %eax
	movl	(%rsi,%rcx,4), %edx
	cmpl	%edx, %eax
	cmovll	%eax, %edx
	movl	(%rbp,%rcx,4), %eax
	subl	%edx, %eax
	movl	%eax, (%r10,%rcx,4)
	addq	$2, %rcx
	addq	%r9, %rbx
	addq	%r9, %r13
	cmpq	%rcx, %r8
	jne	 .L10
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq