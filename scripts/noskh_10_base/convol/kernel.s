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
	movl	%r10d, %r15d
	andl	$-2, %r15d
	movq	$-1, %r11
	xorl	%r14d, %r14d
	jmp	 .L2
	nop
.L5:
	movl	%eax, %eax
	movss	(%rdx,%rax,4), %xmm1
	cvtss2sd	%xmm1, %xmm1
.L6:
	cvtsd2ss	%xmm1, %xmm1
	mulss	(%rcx,%rbx,4), %xmm1
	addss	%xmm1, %xmm0
.L4:
	movss	%xmm0, (%r8,%r14,4)
	addq	$1, %r14
	addq	$1, %r11
	cmpq	%r9, %r14
	je	 .L0
.L2:
	xorps	%xmm0, %xmm0
	cmpl	$1, %esi
	jne	 .L3
	xorl	%ebx, %ebx
.L8:
	testb	$1, %r10b
	je	 .L4
	movq	%r14, %rax
	subq	%rbx, %rax
	jns	 .L5
	xorps	%xmm1, %xmm1
	jmp	 .L6
	nopl	(%rax)
.L3:
	movq	%r11, %rdi
	xorl	%ebx, %ebx
	jmp	 .L7
	nopw	(%rax,%rax)
.L10:
	cvtsd2ss	%xmm2, %xmm2
	mulss	(%rcx,%rbx,4), %xmm2
	addss	%xmm2, %xmm0
	cvtsd2ss	%xmm1, %xmm1
	mulss	4(%rcx,%rbx,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$2, %rbx
	addq	$-2, %rdi
	cmpq	%rbx, %r15
	je	 .L8
.L7:
	movq	%rdi, %rax
	incq	%rax
	xorps	%xmm1, %xmm1
	xorps	%xmm2, %xmm2
	js	 .L9
	movl	%eax, %eax
	movss	(%rdx,%rax,4), %xmm2
	cvtss2sd	%xmm2, %xmm2
.L9:
	testq	%rdi, %rdi
	js	 .L10
	movl	%edi, %eax
	movss	(%rdx,%rax,4), %xmm1
	cvtss2sd	%xmm1, %xmm1
	jmp	 .L10
.L1:
	shlq	$2, %r9
	movq	%r8, %rdi
	xorl	%esi, %esi
	movq	%r9, %rdx
	callq	 .L0
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq