dag_src:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r13d
	movl	%r13d, %r11d
	andl	$-8, %r11d
	leaq	-8(%r11), %r8
	movq	%r8, %r9
	shrq	$3, %r9
	addq	$1, %r9
	movq	%r9, %r10
	andq	$-2, %r10
	leaq	48(%rdi), %rcx
	leaq	(,%r13,4), %r14
	xorl	%r15d, %r15d
	movdqa	, %xmm0 <dag_src+0x49>
	pxor	%xmm1, %xmm1
	movq	%rdi, %rbx
	xorl	%r12d, %r12d
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nop
.L7:
	movl	%eax, (%rsi,%r12,4)
	addq	$1, %r12
	addq	%r14, %rcx
	addq	%r14, %rbx
	cmpq	%r13, %r12
	je	 .L0
.L1:
	cmpl	$8, %edx
	jae	 .L2
	movl	$1, %eax
	xorl	%ebp, %ebp
	jmp	 .L3
	nopl	(%rax,%rax)
.L2:
	testq	%r8, %r8
	je	 .L4
	movq	%r10, %rbp
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm2
	movdqa	%xmm0, %xmm3
nopw	%cs:(%rax,%rax)
.L5:
	movdqu	-48(%rcx,%rax,4), %xmm4
	movdqu	-32(%rcx,%rax,4), %xmm5
	movdqu	-16(%rcx,%rax,4), %xmm6
	por	%xmm4, %xmm6
	movdqu	(%rcx,%rax,4), %xmm4
	por	%xmm5, %xmm4
	pcmpeqd	%xmm1, %xmm6
	pand	%xmm6, %xmm2
	pcmpeqd	%xmm1, %xmm4
	pand	%xmm4, %xmm3
	addq	$16, %rax
	addq	$-2, %rbp
	jne	 .L5
	testb	$1, %r9b
	je	 .L6
.L8:
	movq	%r12, %rbp
	imulq	%r13, %rbp
	addq	%rbp, %rax
	movdqu	(%rdi,%rax,4), %xmm4
	movdqu	16(%rdi,%rax,4), %xmm5
	pcmpeqd	%xmm1, %xmm4
	pand	%xmm4, %xmm2
	pcmpeqd	%xmm1, %xmm5
	pand	%xmm5, %xmm3
.L6:
	movdqa	%xmm2, %xmm4
	pcmpeqd	%xmm0, %xmm4
	pand	%xmm4, %xmm3
	pandn	%xmm2, %xmm4
	por	%xmm3, %xmm4
	pcmpeqd	%xmm0, %xmm4
	movmskps	%xmm4, %ebp
	xorl	%eax, %eax
	cmpl	$15, %ebp
	sete	%al
	movq	%r11, %rbp
	cmpq	%r13, %r11
	je	 .L7
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	cmpl	$0, (%rbx,%rbp,4)
	cmovnel	%r15d, %eax
	addq	$1, %rbp
	cmpq	%rbp, %r13
	jne	 .L3
	jmp	 .L7
.L4:
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm2
	movdqa	%xmm0, %xmm3
	testb	$1, %r9b
	jne	 .L8
	jmp	 .L6
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq