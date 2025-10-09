gemv:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%r8, -40(%rsp)
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	movl	%edi, %eax
	andl	$-4, %eax
	je	 .L1
	movl	%eax, %eax
	movl	%edi, %r9d
	movl	%esi, %r15d
	movl	%r9d, %r13d
	andl	$3, %r13d
	leaq	-1(%r9), %rsi
	movq	%rsi, -32(%rsp)
	leaq	12(%rdx), %rbx
	leaq	(,%r9,4), %rsi
	movq	%rsi, -8(%rsp)
	leaq	16(%rcx), %rsi
	movq	%rsi, -16(%rsp)
	leaq	16(%rdx), %r8
	movq	%r13, -24(%rsp)
	negq	%r13
	addq	$8, %rdx
	xorl	%r12d, %r12d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movq	-40(%rsp), %rsi
	movss	%xmm0, (%rsi,%r12,4)
	addq	$1, %r12
	movq	-8(%rsp), %rsi
	addq	%rsi, %rbx
	addq	%rsi, %r8
	addq	%rsi, %rdx
	cmpq	%r15, %r12
	je	 .L0
.L2:
	xorps	%xmm0, %xmm0
	movq	%r8, %rbp
	movq	-16(%rsp), %rsi
	xorl	%r11d, %r11d
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movq	%rsi, %r10
	movq	%rbp, %r14
	movss	-12(%rbx,%r11,4), %xmm1
	movss	-8(%rbx,%r11,4), %xmm2
	mulss	(%rcx,%r11,4), %xmm1
	addss	%xmm0, %xmm1
	mulss	4(%rcx,%r11,4), %xmm2
	addss	%xmm1, %xmm2
	movss	-4(%rbx,%r11,4), %xmm1
	mulss	8(%rcx,%r11,4), %xmm1
	addss	%xmm2, %xmm1
	movss	(%rbx,%r11,4), %xmm0
	mulss	12(%rcx,%r11,4), %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %r11
	addq	$16, %rsi
	addq	$16, %rbp
	cmpq	%rax, %r11
	jb	 .L3
	cmpl	%edi, %r11d
	jge	 .L4
	movq	-32(%rsp), %rsi
	subq	%r11, %rsi
	cmpq	$0, -24(%rsp)
	je	 .L5
	movq	%r15, %rbp
	xorl	%r15d, %r15d
	nopl	(%rax)
.L6:
	movss	(%r14), %xmm1
	mulss	(%r10), %xmm1
	addss	%xmm1, %xmm0
	addq	$-1, %r15
	addq	$4, %r10
	addq	$4, %r14
	cmpq	%r15, %r13
	jne	 .L6
	subq	%r15, %r11
	movq	%rbp, %r15
.L5:
	cmpq	$3, %rsi
	jb	 .L4
	nop
.L7:
	movss	-8(%rdx,%r11,4), %xmm1
	movss	-4(%rdx,%r11,4), %xmm2
	mulss	(%rcx,%r11,4), %xmm1
	mulss	4(%rcx,%r11,4), %xmm2
	addss	%xmm0, %xmm1
	movss	(%rdx,%r11,4), %xmm3
	mulss	8(%rcx,%r11,4), %xmm3
	addss	%xmm1, %xmm2
	movss	4(%rdx,%r11,4), %xmm0
	mulss	12(%rcx,%r11,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %r11
	cmpq	%r11, %r9
	jne	 .L7
	jmp	 .L4
.L1:
	movl	%edi, %r15d
	movl	%esi, %r9d
	leaq	-1(%r15), %r10
	movl	%r15d, %eax
	andl	$3, %eax
	movl	%r15d, %r14d
	andl	$-4, %r14d
	leaq	12(%rdx), %rsi
	shlq	$2, %r15
	xorl	%r11d, %r11d
	jmp	 .L8
	nopl	(%rax,%rax)
.L11:
	movq	-40(%rsp), %rdi
	movss	%xmm0, (%rdi,%r11,4)
	addq	$1, %r11
	addq	%r15, %rsi
	addq	%r15, %rdx
	cmpq	%r9, %r11
	je	 .L0
.L8:
	xorps	%xmm0, %xmm0
	xorl	%ebx, %ebx
	cmpq	$3, %r10
	jb	 .L9
	nopl	(%rax)
.L10:
	movss	-12(%rsi,%rbx,4), %xmm1
	movss	-8(%rsi,%rbx,4), %xmm2
	mulss	(%rcx,%rbx,4), %xmm1
	mulss	4(%rcx,%rbx,4), %xmm2
	addss	%xmm0, %xmm1
	movss	-4(%rsi,%rbx,4), %xmm3
	mulss	8(%rcx,%rbx,4), %xmm3
	addss	%xmm1, %xmm2
	movss	(%rsi,%rbx,4), %xmm0
	mulss	12(%rcx,%rbx,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rbx
	cmpq	%rbx, %r14
	jne	 .L10
.L9:
	testq	%rax, %rax
	je	 .L11
	leaq	(%rcx,%rbx,4), %rdi
	leaq	(%rdx,%rbx,4), %rbx
	xorl	%ebp, %ebp
nopw	%cs:(%rax,%rax)
.L12:
	movss	(%rbx,%rbp,4), %xmm1
	mulss	(%rdi,%rbp,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rbp
	cmpq	%rbp, %rax
	jne	 .L12
	jmp	 .L11
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq