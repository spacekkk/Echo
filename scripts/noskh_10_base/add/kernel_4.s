add:
	.cfi_startproc
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	xorl	%ecx, %ecx
	movl	%esi, %r11d
	cmpl	$8, %esi
	jb	 .L1
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	$7, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	movdqu	-28(%rdi,%rcx,4), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, -28(%rdi,%rcx,4)
	addl	%edx, -12(%rdi,%rcx,4)
	addl	%edx, -8(%rdi,%rcx,4)
	addl	%edx, -4(%rdi,%rcx,4)
	addl	%edx, (%rdi,%rcx,4)
	addq	$8, %rcx
	cmpq	%r11, %rcx
	jb	 .L2
	addl	$-7, %ecx
.L1:
	cmpl	%esi, %ecx
	jge	 .L0
	movl	%ecx, %ecx
	movq	%r11, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L3
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L4
	movq	%r10, %rax
	andq	$-2, %rax
	leaq	(%rdi,%rcx,4), %rbx
	addq	$48, %rbx
	xorl	%esi, %esi
	nop
.L5:
	movdqu	-48(%rbx,%rsi,4), %xmm1
	movdqu	-32(%rbx,%rsi,4), %xmm2
	movdqu	-16(%rbx,%rsi,4), %xmm3
	movdqu	(%rbx,%rsi,4), %xmm4
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, -48(%rbx,%rsi,4)
	movdqu	%xmm2, -32(%rbx,%rsi,4)
	paddd	%xmm0, %xmm3
	paddd	%xmm0, %xmm4
	movdqu	%xmm3, -16(%rbx,%rsi,4)
	movdqu	%xmm4, (%rbx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rax
	jne	 .L5
	testb	$1, %r10b
	je	 .L6
.L7:
	addq	%rcx, %rsi
	movdqu	(%rdi,%rsi,4), %xmm1
	movdqu	16(%rdi,%rsi,4), %xmm2
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
.L6:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rcx
	nopw	(%rax,%rax)
.L3:
	addl	%edx, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L3
.L0:
	popq	%rbx
	retq
.L4:
	xorl	%esi, %esi
	testb	$1, %r10b
	jne	 .L7
	jmp	 .L6