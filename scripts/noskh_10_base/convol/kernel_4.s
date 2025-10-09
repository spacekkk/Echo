convol:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	movl	%edi, %r15d
	movl	%esi, %r9d
	movl	%r9d, %r14d
	andl	$-2, %r14d
	movq	$-1, %r10
	xorl	%r11d, %r11d
	jmp	 .L1
	nop
.L3:
	movss	%xmm0, (%r8,%r11,4)
	addq	$1, %r11
	addq	$1, %r10
	cmpq	%r15, %r11
	je	 .L0
.L1:
	xorps	%xmm0, %xmm0
	cmpl	$1, %esi
	jne	 .L2
	xorl	%ebx, %ebx
.L5:
	testb	$1, %r9b
	je	 .L3
	movq	%r11, %rdi
	subq	%rbx, %rdi
	cmpq	%r15, %rdi
	jae	 .L3
	movl	%edi, %eax
	movss	(%rdx,%rax,4), %xmm1
	mulss	(%rcx,%rbx,4), %xmm1
	addss	%xmm1, %xmm0
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nop
.L2:
	movq	%r10, %rdi
	xorl	%ebx, %ebx
	jmp	 .L4
	nopw	(%rax,%rax)
.L7:
	addq	$2, %rbx
	addq	$-2, %rdi
	cmpq	%rbx, %r14
	je	 .L5
.L4:
	leaq	1(%rdi), %rax
	cmpq	%r15, %rax
	jb	 .L6
	cmpq	%r15, %rdi
	jae	 .L7
	jmp	 .L8
	nopl	(%rax)
.L6:
	movl	%eax, %eax
	movss	(%rdx,%rax,4), %xmm1
	mulss	(%rcx,%rbx,4), %xmm1
	addss	%xmm1, %xmm0
	cmpq	%r15, %rdi
	jae	 .L7
.L8:
	movl	%edi, %eax
	movss	(%rdx,%rax,4), %xmm1
	mulss	4(%rcx,%rbx,4), %xmm1
	addss	%xmm1, %xmm0
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq