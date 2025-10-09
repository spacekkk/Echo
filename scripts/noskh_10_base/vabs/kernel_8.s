vabs:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	jle	 .L1
	movl	%eax, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqa	%xmm0, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm0
	pxor	%xmm2, %xmm0
	movdqu	%xmm0, (%rdi,%rax,4)
	movdqa	%xmm1, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm1
	pxor	%xmm0, %xmm1
	movdqu	%xmm1, 16(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%rcx, %rax
	jb	 .L2
	cmpl	%esi, %eax
	jl	 .L3
	jmp	 .L0
.L1:
	xorl	%eax, %eax
	cmpl	%esi, %eax
	jge	 .L0
.L3:
	movl	%eax, %eax
	movl	%esi, %r11d
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$8, %r10
	jb	 .L4
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L5
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%esi, %esi
	nopl	(%rax)
.L6:
	movdqu	-48(%rcx,%rsi,4), %xmm0
	movdqu	-32(%rcx,%rsi,4), %xmm1
	movdqu	-16(%rcx,%rsi,4), %xmm2
	movdqu	(%rcx,%rsi,4), %xmm3
	movdqa	%xmm0, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm0
	pxor	%xmm4, %xmm0
	movdqa	%xmm1, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm1
	pxor	%xmm4, %xmm1
	movdqu	%xmm0, -48(%rcx,%rsi,4)
	movdqu	%xmm1, -32(%rcx,%rsi,4)
	movdqa	%xmm2, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm2
	pxor	%xmm0, %xmm2
	movdqa	%xmm3, %xmm0
	psrad	$31, %xmm0
	paddd	%xmm0, %xmm3
	pxor	%xmm0, %xmm3
	movdqu	%xmm2, -16(%rcx,%rsi,4)
	movdqu	%xmm3, (%rcx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L6
	testb	$1, %r9b
	je	 .L7
.L8:
	addq	%rax, %rsi
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	movdqa	%xmm0, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm0
	pxor	%xmm2, %xmm0
	movdqa	%xmm1, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm1
	pxor	%xmm2, %xmm1
	movdqu	%xmm0, (%rdi,%rsi,4)
	movdqu	%xmm1, 16(%rdi,%rsi,4)
.L7:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movl	(%rdi,%rax,4), %ecx
	movl	%ecx, %edx
	negl	%edx
	cmovsl	%ecx, %edx
	movl	%edx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L4
.L0:
	retq
.L5:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L8
	jmp	 .L7