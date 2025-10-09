ger:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r8d, %r8d
	jle	 .L0
	movq	%rdx, %r15
	movslq	%r9d, %rdx
	movl	%r8d, %r9d
	movl	%ecx, %r13d
	leaq	(%rdi,%r13,4), %rax
	movq	%rax, -24(%rsp)
	movl	%r13d, %eax
	andl	$-8, %eax
	movq	%rax, -32(%rsp)
	movq	%r13, %rax
	negq	%rax
	movq	%rax, -16(%rsp)
	leaq	16(%r15), %r14
	leaq	(,%rdx,4), %rax
	movq	%rax, -8(%rsp)
	leaq	(,%r13,4), %r12
	andq	$-32, %r12
	leaq	4(%r15), %rax
	xorl	%ebp, %ebp
	movl	%ecx, -52(%rsp)
	movq	%rdx, -40(%rsp)
	movq	%r9, -48(%rsp)
	jmp	 .L1
	nopl	(%rax)
.L4:
	addq	$1, %rbp
	movq	-8(%rsp), %rbx
	addq	%rbx, %r14
	addq	%rbx, %rax
	cmpq	%r9, %rbp
	je	 .L0
.L1:
	movq	%rbp, %r10
	imulq	%rdx, %r10
	cmpl	$8, %ecx
	jae	 .L2
	xorl	%r8d, %r8d
.L7:
	movq	%r8, %r11
	testb	$1, %r13b
	je	 .L3
	movss	(%rdi,%r8,4), %xmm0
	addq	%r8, %r10
	mulss	(%rsi,%rbp,4), %xmm0
	addss	(%r15,%r10,4), %xmm0
	movss	%xmm0, (%r15,%r10,4)
	movq	%r8, %r11
	orq	$1, %r11
.L3:
	notq	%r8
	cmpq	-16(%rsp), %r8
	je	 .L4
	nop
.L5:
	movss	(%rdi,%r11,4), %xmm0
	mulss	(%rsi,%rbp,4), %xmm0
	addss	-4(%rax,%r11,4), %xmm0
	movss	%xmm0, -4(%rax,%r11,4)
	movss	4(%rdi,%r11,4), %xmm0
	mulss	(%rsi,%rbp,4), %xmm0
	addss	(%rax,%r11,4), %xmm0
	movss	%xmm0, (%rax,%r11,4)
	addq	$2, %r11
	cmpq	%r11, %r13
	jne	 .L5
	jmp	 .L4
	nop
.L2:
	leaq	(%r10,%r13), %r8
	leaq	(%r15,%r10,4), %rbx
	movq	%r15, %rdx
	leaq	(%r15,%r8,4), %r8
	leaq	(%rsi,%rbp,4), %r11
	addq	$4, %r11
	leaq	(%rsi,%rbp,4), %r9
	cmpq	-24(%rsp), %rbx
	setb	%r15b
	cmpq	%rdi, %r8
	seta	%cl
	cmpq	%r11, %rbx
	setb	%bl
	cmpq	%r8, %r9
	setb	%r11b
	testb	%cl, %r15b
	jne	 .L6
	movl	$0, %r8d
	andb	%r11b, %bl
	movl	-52(%rsp), %ecx
	movq	%rdx, %r15
	movq	-40(%rsp), %rdx
	movq	-48(%rsp), %r9
	jne	 .L7
	movss	(%rsi,%rbp,4), %xmm0
	shufps	$0, %xmm0, %xmm0
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L8:
	movups	(%rdi,%rbx), %xmm1
	movups	16(%rdi,%rbx), %xmm2
	movups	-16(%r14,%rbx), %xmm3
	movups	(%r14,%rbx), %xmm4
	mulps	%xmm0, %xmm1
	addps	%xmm3, %xmm1
	mulps	%xmm0, %xmm2
	addps	%xmm4, %xmm2
	movups	%xmm1, -16(%r14,%rbx)
	movups	%xmm2, (%r14,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r12
	jne	 .L8
	movq	-32(%rsp), %rbx
	movq	%rbx, %r8
	cmpq	%r13, %rbx
	je	 .L4
	jmp	 .L7
.L6:
	xorl	%r8d, %r8d
	movl	-52(%rsp), %ecx
	movq	%rdx, %r15
	movq	-40(%rsp), %rdx
	movq	-48(%rsp), %r9
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq