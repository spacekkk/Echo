gemv:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r10d
	movl	%edi, %r9d
	leaq	-1(%r10), %r11
	movl	%r10d, %r12d
	andl	$3, %r12d
	movl	%r10d, %r15d
	andl	$-4, %r15d
	leaq	12(%rdx), %rdi
	shlq	$2, %r10
	xorl	%r14d, %r14d
	jmp	 .L1
	nopl	(%rax)
.L4:
	movss	%xmm0, (%r8,%r14,4)
	addq	$1, %r14
	addq	%r10, %rdi
	addq	%r10, %rdx
	cmpq	%r9, %r14
	je	 .L0
.L1:
	xorps	%xmm0, %xmm0
	xorl	%ebx, %ebx
	cmpq	$3, %r11
	jb	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movss	-12(%rdi,%rbx,4), %xmm1
	movss	-8(%rdi,%rbx,4), %xmm2
	mulss	(%rcx,%rbx,4), %xmm1
	mulss	4(%rcx,%rbx,4), %xmm2
	addss	%xmm0, %xmm1
	movss	-4(%rdi,%rbx,4), %xmm3
	mulss	8(%rcx,%rbx,4), %xmm3
	addss	%xmm1, %xmm2
	movss	(%rdi,%rbx,4), %xmm0
	mulss	12(%rcx,%rbx,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rbx
	cmpq	%rbx, %r15
	jne	 .L3
.L2:
	testq	%r12, %r12
	je	 .L4
	leaq	(%rcx,%rbx,4), %rsi
	leaq	(%rdx,%rbx,4), %rbx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L5:
	movss	(%rbx,%rax,4), %xmm1
	mulss	(%rsi,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rax
	cmpq	%rax, %r12
	jne	 .L5
	jmp	 .L4
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq