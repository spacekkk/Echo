matinit:
	.cfi_startproc
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	testl	%edx, %edx
	jle	 .L0
	addl	$7, %edx
	andl	$-8, %edx
	imull	%esi, %edx
	xorl	%eax, %eax
	movl	%edx, %r11d
	cmpl	$8, %edx
	jl	 .L1
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%eax, %eax
	nop
.L2:
	movq	%rax, %rsi
	addq	$8, %rax
	movdqu	%xmm0, (%rdi,%rsi,4)
	movdqu	%xmm0, 16(%rdi,%rsi,4)
	addq	$16, %rsi
	cmpq	%r11, %rsi
	jbe	 .L2
.L1:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %edx
	movq	%r11, %r9
	subq	%rdx, %r9
	cmpq	$8, %r9
	jb	 .L3
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	movl	%esi, %r10d
	andl	$3, %r10d
	cmpq	$24, %rax
	jae	 .L4
	xorl	%eax, %eax
	jmp	 .L5
.L4:
	andq	$-4, %rsi
	leaq	(%rdi,%rdx,4), %rbx
	addq	$112, %rbx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movdqu	%xmm0, -112(%rbx,%rax,4)
	movdqu	%xmm0, -96(%rbx,%rax,4)
	movdqu	%xmm0, -80(%rbx,%rax,4)
	movdqu	%xmm0, -64(%rbx,%rax,4)
	movdqu	%xmm0, -48(%rbx,%rax,4)
	movdqu	%xmm0, -32(%rbx,%rax,4)
	movdqu	%xmm0, -16(%rbx,%rax,4)
	movdqu	%xmm0, (%rbx,%rax,4)
	addq	$32, %rax
	addq	$-4, %rsi
	jne	 .L6
.L5:
	testq	%r10, %r10
	je	 .L7
	addq	%rdx, %rax
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r10
	xorl	%esi, %esi
	nop
.L8:
	movdqu	%xmm0, -16(%rax,%rsi)
	movdqu	%xmm0, (%rax,%rsi)
	addq	$32, %rsi
	cmpq	%rsi, %r10
	jne	 .L8
.L7:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rdx
	nopl	(%rax)
.L3:
	movl	%ecx, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %r11
	jne	 .L3
.L0:
	popq	%rbx
	retq