replace_last:
	.cfi_startproc
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	leal	-1(%rsi), %eax
	movl	(%rdi,%rax,4), %r11d
	xorl	%eax, %eax
	movl	%esi, %ecx
	cmpl	$8, %esi
	jb	 .L1
	movd	%r11d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L2:
	movq	%rax, %rdx
	addq	$8, %rax
	movdqu	%xmm0, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
	addq	$16, %rdx
	cmpq	%rcx, %rdx
	jbe	 .L2
.L1:
	cmpl	%esi, %eax
	jge	 .L0
	movl	%eax, %edx
	movq	%rcx, %r9
	subq	%rdx, %r9
	cmpq	$8, %r9
	jb	 .L3
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%r11d, %xmm0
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
	nop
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
	movl	%r11d, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	jne	 .L3
.L0:
	popq	%rbx
	retq