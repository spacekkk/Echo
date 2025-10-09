convol:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r9d
	shrl	%r9d
	movl	%edi, %r10d
	movl	%esi, %r11d
	movl	%r11d, %r15d
	andl	$-2, %r15d
	movl	%r9d, %r14d
	negl	%r14d
	xorl	%r12d, %r12d
	jmp	 .L1
nopw	%cs:(%rax,%rax)
.L3:
	addq	$1, %r12
	addl	$1, %r14d
	cmpq	%r10, %r12
	je	 .L0
.L1:
	movl	$0, (%r8,%r12,4)
	xorps	%xmm0, %xmm0
	cmpl	$1, %esi
	jne	 .L2
	xorl	%ebp, %ebp
.L5:
	testb	$1, %r11b
	je	 .L3
	movl	%r12d, %ebx
	subl	%r9d, %ebx
	movl	%ebp, %eax
	addl	%ebx, %eax
	js	 .L3
	cmpl	%edi, %eax
	jge	 .L3
	movl	%eax, %eax
	movss	(%rdx,%rax,4), %xmm1
	mulss	(%rcx,%rbp,4), %xmm1
	addss	%xmm0, %xmm1
	movss	%xmm1, (%r8,%r12,4)
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	movl	%r14d, %ebx
	xorl	%ebp, %ebp
	jmp	 .L4
	nopw	(%rax,%rax)
.L7:
	addq	$2, %rbp
	addl	$2, %ebx
	cmpq	%rbp, %r15
	je	 .L5
.L4:
	testl	%ebx, %ebx
	js	 .L6
	cmpl	%edi, %ebx
	jge	 .L6
	movl	%ebx, %eax
	movss	(%rdx,%rax,4), %xmm1
	mulss	(%rcx,%rbp,4), %xmm1
	addss	%xmm1, %xmm0
	movss	%xmm0, (%r8,%r12,4)
.L6:
	movl	%ebx, %eax
	incl	%eax
	js	 .L7
	cmpl	%edi, %eax
	jge	 .L7
	movl	%eax, %eax
	movss	(%rdx,%rax,4), %xmm1
	mulss	4(%rcx,%rbp,4), %xmm1
	addss	%xmm1, %xmm0
	movss	%xmm0, (%r8,%r12,4)
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq