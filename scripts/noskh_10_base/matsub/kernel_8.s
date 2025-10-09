matsub:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r13d
	movl	%edx, %r10d
	movl	%r13d, %eax
	andl	$-8, %eax
	movq	%rax, -16(%rsp)
	addq	$-8, %rax
	movq	%rax, -24(%rsp)
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movq	%rdx, %rax
	movq	%rdx, -32(%rsp)
	andq	$-2, %rdx
	movq	%rdx, -40(%rsp)
	movq	%r13, %rax
	negq	%rax
	movq	%rax, -8(%rsp)
	leaq	48(%rdi), %rdx
	leaq	(,%r13,4), %r12
	leaq	48(%rsi), %r14
	leaq	4(%rsi), %r15
	leaq	4(%rdi), %rbp
	xorl	%r9d, %r9d
	jmp	 .L1
	nopl	(%rax,%rax)
.L8:
	addq	$1, %r9
	addq	%r12, %rdx
	addq	%r12, %r14
	addq	%r12, %r15
	addq	%r12, %rbp
	cmpq	%r10, %r9
	je	 .L0
.L1:
	movq	%r9, %r11
	imulq	%r13, %r11
	cmpl	$8, %ecx
	jae	 .L2
	xorl	%r8d, %r8d
	jmp	 .L3
	nopl	(%rax)
.L2:
	movq	%r10, %rax
	leaq	(%r11,%r13), %r10
	leaq	(%rsi,%r10,4), %r8
	leaq	(%rdi,%r11,4), %rbx
	cmpq	%r8, %rbx
	jae	 .L4
	leaq	(%rsi,%r11,4), %r8
	leaq	(%rdi,%r10,4), %rbx
	cmpq	%rbx, %r8
	jae	 .L4
	xorl	%r8d, %r8d
	movq	%rax, %r10
	jmp	 .L3
	nopl	(%rax)
.L4:
	cmpq	$0, -24(%rsp)
	je	 .L5
	movq	-40(%rsp), %r8
	xorl	%r10d, %r10d
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movdqu	-48(%r14,%r10,4), %xmm0
	movdqu	-32(%r14,%r10,4), %xmm1
	movdqu	-48(%rdx,%r10,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%rdx,%r10,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%rdx,%r10,4), %xmm1
	movdqu	(%rdx,%r10,4), %xmm3
	movdqu	%xmm2, -48(%rdx,%r10,4)
	movdqu	%xmm0, -32(%rdx,%r10,4)
	movdqu	-16(%r14,%r10,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%r14,%r10,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%rdx,%r10,4)
	movdqu	%xmm3, (%rdx,%r10,4)
	addq	$16, %r10
	addq	$-2, %r8
	jne	 .L6
	testb	$1, -32(%rsp)
	je	 .L7
.L11:
	addq	%r11, %r10
	movdqu	(%rsi,%r10,4), %xmm0
	movdqu	16(%rsi,%r10,4), %xmm1
	movdqu	(%rdi,%r10,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%r10,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%r10,4)
	movdqu	%xmm0, 16(%rdi,%r10,4)
.L7:
	movq	-16(%rsp), %rbx
	movq	%rbx, %r8
	cmpq	%r13, %rbx
	movq	%rax, %r10
	je	 .L8
	nopl	(%rax,%rax)
.L3:
	movq	%r8, %rbx
	testb	$1, %r13b
	je	 .L9
	addq	%r8, %r11
	movl	(%rsi,%r11,4), %ebx
	subl	%ebx, (%rdi,%r11,4)
	movq	%r8, %rbx
	orq	$1, %rbx
.L9:
	notq	%r8
	cmpq	-8(%rsp), %r8
	je	 .L8
	nopl	(%rax)
.L10:
	movl	-4(%r15,%rbx,4), %eax
	subl	%eax, -4(%rbp,%rbx,4)
	movl	(%r15,%rbx,4), %eax
	subl	%eax, (%rbp,%rbx,4)
	addq	$2, %rbx
	cmpq	%rbx, %r13
	jne	 .L10
	jmp	 .L8
.L5:
	xorl	%r10d, %r10d
	testb	$1, -32(%rsp)
	jne	 .L11
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq