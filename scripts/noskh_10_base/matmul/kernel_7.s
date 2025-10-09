matmul:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$40, %rsp
	movq	%rdx, 8(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r9d, %r9d
	jle	 .L0
	movl	%r9d, %r11d
	testl	%r8d, %r8d
	jle	 .L1
	movl	%r8d, %r9d
	movl	%ecx, %eax
	movq	%rax, 24(%rsp)
	movl	%r9d, %ecx
	andl	$-2, %ecx
	leaq	4(%rsi), %rax
	leaq	(,%r9,4), %rdx
	movq	%rdx, 16(%rsp)
	leaq	(,%r11,8), %rbx
	xorl	%r13d, %r13d
	jmp	 .L2
	nop
.L4:
	movq	32(%rsp), %r13
	addq	$1, %r13
	addq	16(%rsp), %rax
	cmpq	24(%rsp), %r13
	je	 .L0
.L2:
	movq	%r13, %r12
	imulq	%r11, %r12
	movq	%r13, 32(%rsp)
	imulq	%r9, %r13
	movq	8(%rsp), %rdx
	xorl	%r10d, %r10d
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L8:
	addq	$1, %r10
	addq	$4, %rdx
	cmpq	%r11, %r10
	je	 .L4
.L3:
	leaq	(%r10,%r12), %r14
	movl	$0, (%rdi,%r14,4)
	xorps	%xmm0, %xmm0
	cmpl	$1, %r8d
	jne	 .L5
	xorl	%r15d, %r15d
	jmp	 .L6
	nopw	(%rax,%rax)
.L5:
	movq	%rdx, %rbp
	xorl	%r15d, %r15d
nopw	%cs:(%rax,%rax)
.L7:
	movss	-4(%rax,%r15,4), %xmm1
	mulss	(%rbp), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%r14,4)
	movss	(%rax,%r15,4), %xmm0
	mulss	(%rbp,%r11,4), %xmm0
	addss	%xmm1, %xmm0
	movss	%xmm0, (%rdi,%r14,4)
	addq	$2, %r15
	addq	%rbx, %rbp
	cmpq	%r15, %rcx
	jne	 .L7
.L6:
	testb	$1, %r9b
	je	 .L8
	leaq	(%r15,%r13), %rbp
	movss	(%rsi,%rbp,4), %xmm1
	imulq	%r11, %r15
	addq	%r10, %r15
	movq	8(%rsp), %rbp
	mulss	(%rbp,%r15,4), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%r14,4)
	jmp	 .L8
.L1:
	movl	%ecx, %edx
	imulq	%r11, %rdx
	shlq	$2, %rdx
	xorl	%esi, %esi
	callq	 .L0
.L0:
	addq	$40, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq