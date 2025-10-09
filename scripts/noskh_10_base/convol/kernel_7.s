convol:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edi, %edi
	jle	 .L0
	movl	%edi, %r9d
	testl	%esi, %esi
	jle	 .L1
	movl	%esi, %r10d
	movl	%r10d, %r14d
	andl	$-2, %r14d
	movq	$-1, %r11
	xorl	%r15d, %r15d
	jmp	 .L2
	nop
.L4:
	addq	$1, %r15
	addq	$1, %r11
	cmpq	%r9, %r15
	je	 .L0
.L2:
	movl	$0, (%rdx,%r15,4)
	xorps	%xmm0, %xmm0
	cmpl	$1, %esi
	jne	 .L3
	xorl	%ebx, %ebx
.L6:
	testb	$1, %r10b
	je	 .L4
	movq	%r15, %rdi
	subq	%rbx, %rdi
	js	 .L4
	movl	%edi, %eax
	movss	(%rcx,%rax,4), %xmm1
	mulss	(%r8,%rbx,4), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%rdx,%r15,4)
	jmp	 .L4
	nopw	(%rax,%rax)
.L3:
	movq	%r11, %rax
	xorl	%ebx, %ebx
	jmp	 .L5
	nopw	(%rax,%rax)
.L8:
	addq	$2, %rbx
	addq	$-2, %rax
	cmpq	%rbx, %r14
	je	 .L6
.L5:
	movq	%rax, %rdi
	incq	%rdi
	js	 .L7
	movl	%edi, %edi
	movss	(%rcx,%rdi,4), %xmm1
	mulss	(%r8,%rbx,4), %xmm1
	addss	%xmm1, %xmm0
	movss	%xmm0, (%rdx,%r15,4)
.L7:
	testq	%rax, %rax
	js	 .L8
	movl	%eax, %edi
	movss	(%rcx,%rdi,4), %xmm1
	mulss	4(%r8,%rbx,4), %xmm1
	addss	%xmm1, %xmm0
	movss	%xmm0, (%rdx,%r15,4)
	jmp	 .L8
.L1:
	shlq	$2, %r9
	movq	%rdx, %rdi
	xorl	%esi, %esi
	movq	%r9, %rdx
	callq	 .L0
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq