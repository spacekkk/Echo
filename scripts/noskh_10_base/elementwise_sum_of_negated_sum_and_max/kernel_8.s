elementwise_sum_of_negated_sum_and_max:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r15d
	xorl	%eax, %eax
	jmp	 .L1
	nopl	(%rax)
.L3:
	addq	$1, %rax
	cmpq	%rax, %r15
	je	 .L2
.L1:
	cmpl	%eax, %ecx
	movl	%eax, %ebp
	cmovgl	%ecx, %ebp
	testb	$3, %al
	jne	 .L3
	cmpl	%eax, %ebp
	je	 .L3
	movslq	%ebp, %r11
	leaq	-1(%r11), %rbx
	movl	$1, %ebp
	subl	(%rdi,%rax,4), %ebp
	movl	%ebp, (%rdx,%rax,4)
	cmpl	%eax, %ebx
	je	 .L3
	leaq	-2(%r11), %rbp
	subl	4(%rdi,%rax,4), %r10d
	movl	%r10d, 4(%rdx,%rax,4)
	cmpl	%eax, %ebp
	je	 .L3
	addq	$-3, %r11
	subl	8(%rdi,%rax,4), %r8d
	movl	%r8d, 8(%rdx,%rax,4)
	cmpl	%eax, %r11d
	je	 .L3
	subl	12(%rdi,%rax,4), %r9d
	movl	%r9d, 12(%rdx,%rax,4)
	jmp	 .L3
.L2:
	testl	%ecx, %ecx
	jle	 .L0
	leaq	16(%rdi), %r9
	leaq	16(%rsi), %r10
	leaq	16(%rdx), %r13
	movl	$8, %r11d
	xorl	%r14d, %r14d
	xorl	%r12d, %r12d
	xorl	%ebx, %ebx
	movq	%r15, -56(%rsp)
	movl	%ecx, -60(%rsp)
	jmp	 .L4
	nopl	(%rax)
.L5:
	addq	$1, %r12
	addq	$-8, %r14
	movl	-36(%rsp), %r11d
	addl	$8, %r11d
	addq	$32, %r9
	addq	$32, %r10
	addq	$32, %r13
	movq	-8(%rsp), %rbx
	cmpl	%r15d, %ebx
	jge	 .L0
.L4:
	cmpl	%r11d, %ecx
	movl	%r11d, -36(%rsp)
	cmovll	%ecx, %r11d
	leal	8(%rbx), %ebp
	cmpl	%ebp, %ecx
	cmovll	%ecx, %ebp
	movq	%r12, %rax
	movq	%r14, %r12
	movq	%r15, %r14
	leaq	8(%rbx), %r15
	cmpl	%ecx, %r15d
	movl	%ecx, %r8d
	movq	%r15, -8(%rsp)
	cmovll	%r15d, %ecx
	movq	%r14, %r15
	movq	%r12, %r14
	movq	%rax, %r12
	movl	%ecx, %eax
	movl	%r8d, %ecx
	movl	%eax, -40(%rsp)
	cmpl	%ebx, %eax
	jle	 .L5
	leaq	(,%r12,8), %r15
	movslq	%ebp, %rax
	subq	%r15, %rax
	cmpq	$8, %rax
	jae	 .L6
.L8:
	movl	-60(%rsp), %ecx
	movq	-56(%rsp), %r15
.L10:
	movslq	-40(%rsp), %r11
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	movl	(%rdi,%rbx,4), %ebp
	movl	(%rsi,%rbx,4), %eax
	cmpl	%eax, %ebp
	cmovgl	%ebp, %eax
	addl	%eax, (%rdx,%rbx,4)
	addq	$1, %rbx
	cmpq	%r11, %rbx
	jl	 .L7
	jmp	 .L5
	nopl	(%rax)
.L6:
	leaq	(%rdx,%rbx,4), %rcx
	movq	%rcx, -24(%rsp)
	leaq	(,%rbx,4), %rbp
	orq	$4, %rbp
	leaq	(%rdx,%rbp), %r15
	leaq	(%r15,%rax,4), %rcx
	addq	$-4, %rcx
	movq	%rcx, -16(%rsp)
	leaq	(%rdi,%rbx,4), %rcx
	movq	%rcx, -32(%rsp)
	leaq	(%rdi,%rbp), %r15
	leaq	(%r15,%rax,4), %r8
	addq	$-4, %r8
	leaq	(%rsi,%rbx,4), %r15
	movq	%r15, -48(%rsp)
	addq	%rsi, %rbp
	leaq	-4(%rbp,%rax,4), %rbp
	movq	-24(%rsp), %rcx
	cmpq	%r8, %rcx
	setb	-61(%rsp)
	movq	-16(%rsp), %r8
	cmpq	%r8, -32(%rsp)
	setb	%r15b
	cmpq	%rbp, %rcx
	setb	%bpl
	cmpq	%r8, -48(%rsp)
	setb	%cl
	testb	%r15b, -61(%rsp)
	jne	 .L8
	andb	%cl, %bpl
	jne	 .L8
	movslq	%r11d, %rbp
	addq	%r14, %rbp
	andq	$-8, %rbp
	movq	%rax, %rcx
	andq	$-8, %rcx
	movq	%rcx, -48(%rsp)
	addq	%rcx, %rbx
	xorl	%r11d, %r11d
	movl	-60(%rsp), %ecx
	movq	-56(%rsp), %r15
	nop
.L9:
	movdqu	-16(%r9,%r11,4), %xmm0
	movdqu	(%r9,%r11,4), %xmm1
	movdqu	-16(%r10,%r11,4), %xmm2
	movdqu	(%r10,%r11,4), %xmm3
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
	movdqu	-16(%r13,%r11,4), %xmm1
	paddd	%xmm4, %xmm1
	movdqu	(%r13,%r11,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, -16(%r13,%r11,4)
	movdqu	%xmm2, (%r13,%r11,4)
	addq	$8, %r11
	cmpq	%r11, %rbp
	jne	 .L9
	cmpq	-48(%rsp), %rax
	je	 .L5
	jmp	 .L10
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq