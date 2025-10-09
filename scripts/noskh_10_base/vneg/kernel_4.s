vneg:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %eax
	shrl	$3, %eax
	cmpl	$1, %eax
	jne	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
.L2:
	movl	%eax, %edx
	andl	$-2, %edx
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
.L4:
	movdqu	(%rdi,%rcx,4), %xmm0
	movdqu	16(%rdi,%rcx,4), %xmm1
	movdqu	32(%rdi,%rcx,4), %xmm2
	movdqu	48(%rdi,%rcx,4), %xmm3
	pxor	%xmm4, %xmm4
	psubd	%xmm0, %xmm4
	movdqu	%xmm4, (%rdi,%rcx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, 16(%rdi,%rcx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm2, %xmm0
	movdqu	%xmm0, 32(%rdi,%rcx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm3, %xmm0
	movdqu	%xmm0, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rdx
	jne	 .L4
.L3:
	testb	$1, %al
	je	 .L1
	leaq	(,%rcx,4), %rax
	movdqu	(%rdi,%rcx,4), %xmm0
	pxor	%xmm1, %xmm1
	pxor	%xmm2, %xmm2
	psubd	%xmm0, %xmm2
	movdqu	%xmm2, (%rdi,%rcx,4)
	orq	$16, %rax
	movdqu	(%rdi,%rax), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax)
.L1:
	movl	%esi, %eax
	andl	$-8, %eax
	cmpl	%esi, %eax
	jge	 .L0
	cltq
	movslq	%esi, %r11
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
	nop
.L7:
	movdqu	-48(%rcx,%rsi,4), %xmm0
	movdqu	-32(%rcx,%rsi,4), %xmm1
	movdqu	-16(%rcx,%rsi,4), %xmm2
	movdqu	(%rcx,%rsi,4), %xmm3
	pxor	%xmm4, %xmm4
	psubd	%xmm0, %xmm4
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm4, -48(%rcx,%rsi,4)
	movdqu	%xmm0, -32(%rcx,%rsi,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm2, %xmm0
	pxor	%xmm1, %xmm1
	psubd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%rcx,%rsi,4)
	movdqu	%xmm1, (%rcx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L9:
	addq	%rax, %rsi
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	pxor	%xmm2, %xmm2
	pxor	%xmm3, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm1, %xmm2
	movdqu	%xmm3, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
.L8:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
	nop
.L5:
	negl	(%rdi,%rax,4)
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