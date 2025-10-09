gemv:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L1
	movl	%esi, %r9d
	movl	%edi, %r10d
	movl	%r9d, %r14d
	andl	$-2, %r14d
	leaq	4(%rdx), %r15
	leaq	(,%r9,4), %r11
	xorl	%edi, %edi
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	addq	$1, %rdi
	addq	%r11, %r15
	cmpq	%r10, %rdi
	je	 .L0
.L2:
	movl	$0, (%r8,%rdi,4)
	xorps	%xmm0, %xmm0
	xorl	%eax, %eax
	cmpl	$1, %esi
	je	 .L3
	nop
.L4:
	movss	-4(%r15,%rax,4), %xmm1
	mulss	(%rcx,%rax,4), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%r8,%rdi,4)
	movss	(%r15,%rax,4), %xmm0
	mulss	4(%rcx,%rax,4), %xmm0
	addss	%xmm1, %xmm0
	movss	%xmm0, (%r8,%rdi,4)
	addq	$2, %rax
	cmpq	%rax, %r14
	jne	 .L4
.L3:
	testb	$1, %r9b
	je	 .L5
	movq	%rdi, %rbx
	imulq	%r9, %rbx
	addq	%rax, %rbx
	movss	(%rdx,%rbx,4), %xmm1
	mulss	(%rcx,%rax,4), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%r8,%rdi,4)
	jmp	 .L5
.L1:
	movl	%edi, %edx
	shlq	$2, %rdx
	movq	%r8, %rdi
	xorl	%esi, %esi
	callq	 .L0
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq