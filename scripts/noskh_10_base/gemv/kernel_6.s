gemv:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	cmpl	$4, %esi
	jae	 .L1
	movl	%esi, %eax
	movl	%edi, %edi
	addq	$8, %rdx
	shlq	$2, %rax
	xorl	%ebp, %ebp
	xorps	%xmm0, %xmm0
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movss	%xmm1, (%r8,%rbp,4)
	addq	$1, %rbp
	addq	%rax, %rdx
	cmpq	%rbp, %rdi
	je	 .L0
.L2:
	movss	-8(%rdx), %xmm1
	mulss	(%rcx), %xmm1
	addss	%xmm0, %xmm1
	cmpl	$1, %esi
	je	 .L3
	movss	-4(%rdx), %xmm2
	mulss	4(%rcx), %xmm2
	addss	%xmm2, %xmm1
	cmpl	$2, %esi
	je	 .L3
	movss	(%rdx), %xmm2
	mulss	8(%rcx), %xmm2
	addss	%xmm2, %xmm1
	jmp	 .L3
.L1:
	leal	-4(%rsi), %eax
	movl	%esi, %r9d
	andl	$-4, %r9d
	movl	%esi, %r10d
	movl	%edi, %r12d
	movq	%r9, %rdi
	notq	%rdi
	movq	%rdi, -8(%rsp)
	leaq	1(%r9), %rdi
	movq	%rdi, -24(%rsp)
	movq	%r10, %rdi
	negq	%rdi
	movq	%rdi, -16(%rsp)
	leaq	12(%rdx), %rbx
	leaq	(,%r10,4), %r13
	leaq	4(%rdx), %r15
	xorl	%r14d, %r14d
	jmp	 .L4
	nop
.L6:
	movss	%xmm0, (%r8,%r14,4)
	addq	$1, %r14
	addq	%r13, %rbx
	addq	%r13, %r15
	cmpq	%r12, %r14
	je	 .L0
.L4:
	movq	%r14, %rbp
	imulq	%r10, %rbp
	xorps	%xmm0, %xmm0
	xorl	%r11d, %r11d
nopw	%cs:(%rax,%rax)
.L5:
	movss	-12(%rbx,%r11,4), %xmm1
	movss	-8(%rbx,%r11,4), %xmm2
	mulss	(%rcx,%r11,4), %xmm1
	mulss	4(%rcx,%r11,4), %xmm2
	addss	%xmm0, %xmm1
	movss	-4(%rbx,%r11,4), %xmm3
	mulss	8(%rcx,%r11,4), %xmm3
	addss	%xmm1, %xmm2
	movss	(%rbx,%r11,4), %xmm0
	mulss	12(%rcx,%r11,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %r11
	cmpq	%rax, %r11
	jbe	 .L5
	cmpl	%esi, %r9d
	jge	 .L6
	testb	$1, %r10b
	jne	 .L7
	movq	%r9, %rbp
	movaps	%xmm0, %xmm1
	movq	-16(%rsp), %rdi
	cmpq	%rdi, -8(%rsp)
	jne	 .L8
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nop
.L7:
	addq	%r9, %rbp
	movss	(%rdx,%rbp,4), %xmm1
	mulss	(%rcx,%r9,4), %xmm1
	addss	%xmm1, %xmm0
	movq	-24(%rsp), %rbp
	movaps	%xmm0, %xmm1
	movq	-16(%rsp), %rdi
	cmpq	%rdi, -8(%rsp)
	je	 .L6
	nopw	(%rax,%rax)
.L8:
	movl	%ebp, %edi
	movss	-4(%r15,%rbp,4), %xmm2
	mulss	(%rcx,%rdi,4), %xmm2
	movss	(%r15,%rbp,4), %xmm0
	leal	1(%rbp), %edi
	mulss	(%rcx,%rdi,4), %xmm0
	addss	%xmm1, %xmm2
	addss	%xmm2, %xmm0
	addq	$2, %rbp
	movaps	%xmm0, %xmm1
	cmpq	%rbp, %r10
	jne	 .L8
	jmp	 .L6
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq