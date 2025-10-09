array_inc:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %ecx
	andl	$-8, %ecx
	je	 .L1
	movl	%ecx, %eax
	addq	$-1, %rax
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	cmpq	$7, %rax
	jne	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	movq	%rcx, %rdx
	andq	$-2, %rdx
	xorl	%eax, %eax
	pcmpeqd	%xmm0, %xmm0
nopw	%cs:(%rax,%rax)
.L4:
	movdqu	(%rdi,%rax,4), %xmm1
	movdqu	16(%rdi,%rax,4), %xmm2
	movdqu	32(%rdi,%rax,4), %xmm3
	movdqu	48(%rdi,%rax,4), %xmm4
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	paddd	%xmm0, %xmm2
	movdqu	%xmm2, 16(%rdi,%rax,4)
	paddd	%xmm0, %xmm3
	movdqu	%xmm3, 32(%rdi,%rax,4)
	paddd	%xmm0, %xmm4
	movdqu	%xmm4, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %rdx
	jne	 .L4
.L3:
	testb	$1, %cl
	je	 .L1
	leaq	(,%rax,4), %rcx
	movdqu	(%rdi,%rax,4), %xmm0
	pcmpeqd	%xmm1, %xmm1
	paddd	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi,%rcx)
	addq	$8, %rax
.L1:
	cmpl	%esi, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%esi, %r11d
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$8, %r10
	jb	 .L5
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L6
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%esi, %esi
	pcmpeqd	%xmm0, %xmm0
	nop
.L7:
	movdqu	-48(%rcx,%rsi,4), %xmm1
	movdqu	-32(%rcx,%rsi,4), %xmm2
	movdqu	-16(%rcx,%rsi,4), %xmm3
	movdqu	(%rcx,%rsi,4), %xmm4
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, -48(%rcx,%rsi,4)
	movdqu	%xmm2, -32(%rcx,%rsi,4)
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm4
	movdqu	%xmm3, -16(%rcx,%rsi,4)
	movdqu	%xmm4, (%rcx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L9:
	addq	%rax, %rsi
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	pcmpeqd	%xmm2, %xmm2
	psubd	%xmm2, %xmm0
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdi,%rsi,4)
	movdqu	%xmm1, 16(%rdi,%rsi,4)
.L8:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
	nopl	(%rax,%rax)
.L5:
	addl	$1, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L5
.L0:
	retq
.L6:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L9
	jmp	 .L8