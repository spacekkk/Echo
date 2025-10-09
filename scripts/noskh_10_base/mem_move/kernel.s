mem_move:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	movl	%edx, %ebp
	movq	%rsi, %rbx
	movq	%rdi, %r14
	cmpq	%rsi, %rdi
	jb	 .L0
	movslq	%ebp, %r12
	leaq	(%rbx,%r12), %rax
	cmpq	%r14, %rax
	jbe	 .L0
	movq	%r12, %rdi
	callq	 .L1
.L1:
	movq	%rax, %r15
	testl	%r12d, %r12d
	jle	 .L2
	movl	%ebp, %ebp
	movq	%r15, %rdi
	movq	%rbx, %rsi
	movq	%rbp, %rdx
	callq	 .L3
.L3:
	movq	%r14, %rdi
	movq	%r15, %rsi
	movq	%rbp, %rdx
	callq	 .L2
.L2:
	movq	%r15, %rdi
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	jmp	 .L0
.L0:
	testl	%ebp, %ebp
	jle	 .L4
	movl	%ebp, %r8d
	cmpl	$8, %ebp
	jb	 .L5
	leaq	(%rbx,%r8), %rcx
	cmpq	%r14, %rcx
	jbe	 .L6
	leaq	(%r14,%r8), %rcx
	cmpq	%rbx, %rcx
	jbe	 .L6
.L5:
	xorl	%ecx, %ecx
.L17:
	movq	%rcx, %rdx
	notq	%rdx
	addq	%r8, %rdx
	movq	%r8, %rsi
	andq	$3, %rsi
	je	 .L7
	nopl	(%rax)
.L8:
	movzbl	(%rbx,%rcx), %eax
	movb	%al, (%r14,%rcx)
	addq	$1, %rcx
	addq	$-1, %rsi
	jne	 .L8
.L7:
	cmpq	$3, %rdx
	jb	 .L4
	nopl	(%rax,%rax)
.L9:
	movzbl	(%rbx,%rcx), %eax
	movb	%al, (%r14,%rcx)
	movzbl	1(%rbx,%rcx), %eax
	movb	%al, 1(%r14,%rcx)
	movzbl	2(%rbx,%rcx), %eax
	movb	%al, 2(%r14,%rcx)
	movzbl	3(%rbx,%rcx), %eax
	movb	%al, 3(%r14,%rcx)
	addq	$4, %rcx
	cmpq	%rcx, %r8
	jne	 .L9
.L4:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L6:
	cmpl	$32, %ebp
	jae	 .L10
	xorl	%ecx, %ecx
	jmp	 .L11
.L10:
	movl	%r8d, %ecx
	andl	$-32, %ecx
	leaq	-32(%rcx), %rdi
	movq	%rdi, %rsi
	shrq	$5, %rsi
	addq	$1, %rsi
	movl	%esi, %edx
	andl	$3, %edx
	cmpq	$96, %rdi
	jae	 .L12
	xorl	%edi, %edi
	jmp	 .L13
.L12:
	andq	$-4, %rsi
	xorl	%edi, %edi
	nop
.L14:
	movups	(%rbx,%rdi), %xmm0
	movups	16(%rbx,%rdi), %xmm1
	movups	%xmm0, (%r14,%rdi)
	movups	%xmm1, 16(%r14,%rdi)
	movups	32(%rbx,%rdi), %xmm0
	movups	48(%rbx,%rdi), %xmm1
	movups	%xmm0, 32(%r14,%rdi)
	movups	%xmm1, 48(%r14,%rdi)
	movups	64(%rbx,%rdi), %xmm0
	movups	80(%rbx,%rdi), %xmm1
	movups	%xmm0, 64(%r14,%rdi)
	movups	%xmm1, 80(%r14,%rdi)
	movups	96(%rbx,%rdi), %xmm0
	movups	112(%rbx,%rdi), %xmm1
	movups	%xmm0, 96(%r14,%rdi)
	movups	%xmm1, 112(%r14,%rdi)
	subq	$-128, %rdi
	addq	$-4, %rsi
	jne	 .L14
.L13:
	testq	%rdx, %rdx
	je	 .L15
	leaq	(%r14,%rdi), %rsi
	addq	$16, %rsi
	addq	%rbx, %rdi
	addq	$16, %rdi
	shlq	$5, %rdx
	xorl	%ebp, %ebp
	nopw	(%rax,%rax)
.L16:
	movups	-16(%rdi,%rbp), %xmm0
	movups	(%rdi,%rbp), %xmm1
	movups	%xmm0, -16(%rsi,%rbp)
	movups	%xmm1, (%rsi,%rbp)
	addq	$32, %rbp
	cmpq	%rbp, %rdx
	jne	 .L16
.L15:
	cmpq	%r8, %rcx
	je	 .L4
	testb	$24, %r8b
	je	 .L17
.L11:
	movq	%rcx, %rdx
	movl	%r8d, %ecx
	andl	$-8, %ecx
	nopw	(%rax,%rax)
.L18:
	movq	(%rbx,%rdx), %rsi
	movq	%rsi, (%r14,%rdx)
	addq	$8, %rdx
	cmpq	%rdx, %rcx
	jne	 .L18
	cmpq	%r8, %rcx
	je	 .L4
	jmp	 .L17