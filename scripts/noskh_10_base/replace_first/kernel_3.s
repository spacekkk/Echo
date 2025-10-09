replace_first:
	.cfi_startproc
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	movl	(%rdi), %r10d
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %ecx
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addq	$-1, %rcx
	movq	%rcx, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %eax
	andl	$3, %eax
	cmpq	$24, %rcx
	jae	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
.L1:
	xorl	%ecx, %ecx
	jmp	 .L4
.L2:
	andq	$-4, %rdx
	xorl	%ecx, %ecx
	nopw	(%rax,%rax)
.L5:
	movdqu	%xmm0, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
	movdqu	%xmm0, 32(%rdi,%rcx,4)
	movdqu	%xmm0, 48(%rdi,%rcx,4)
	movdqu	%xmm0, 64(%rdi,%rcx,4)
	movdqu	%xmm0, 80(%rdi,%rcx,4)
	movdqu	%xmm0, 96(%rdi,%rcx,4)
	movdqu	%xmm0, 112(%rdi,%rcx,4)
	addq	$32, %rcx
	addq	$-4, %rdx
	jne	 .L5
.L3:
	testq	%rax, %rax
	je	 .L4
	nop
.L6:
	leaq	(,%rcx,4), %rdx
	movdqu	%xmm0, (%rdi,%rcx,4)
	orq	$16, %rdx
	movdqu	%xmm0, (%rdi,%rdx)
	addq	$8, %rcx
	addq	$-1, %rax
	jne	 .L6
.L4:
	cmpl	%esi, %ecx
	jge	 .L0
	movl	%ecx, %ecx
	movl	%esi, %edx
	movq	%rdx, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L7
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rsi
	movq	%rsi, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %r11d
	andl	$3, %r11d
	cmpq	$24, %rsi
	jae	 .L8
	xorl	%esi, %esi
	jmp	 .L9
.L8:
	andq	$-4, %rax
	leaq	(%rdi,%rcx,4), %rbx
	addq	$112, %rbx
	xorl	%esi, %esi
	nopl	(%rax,%rax)
.L10:
	movdqu	%xmm0, -112(%rbx,%rsi,4)
	movdqu	%xmm0, -96(%rbx,%rsi,4)
	movdqu	%xmm0, -80(%rbx,%rsi,4)
	movdqu	%xmm0, -64(%rbx,%rsi,4)
	movdqu	%xmm0, -48(%rbx,%rsi,4)
	movdqu	%xmm0, -32(%rbx,%rsi,4)
	movdqu	%xmm0, -16(%rbx,%rsi,4)
	movdqu	%xmm0, (%rbx,%rsi,4)
	addq	$32, %rsi
	addq	$-4, %rax
	jne	 .L10
.L9:
	testq	%r11, %r11
	je	 .L11
	addq	%rcx, %rsi
	leaq	(%rdi,%rsi,4), %rax
	addq	$16, %rax
	shlq	$5, %r11
	xorl	%esi, %esi
	nop
.L12:
	movdqu	%xmm0, -16(%rax,%rsi)
	movdqu	%xmm0, (%rax,%rsi)
	addq	$32, %rsi
	cmpq	%rsi, %r11
	jne	 .L12
.L11:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rcx
	nopl	(%rax)
.L7:
	movl	%r10d, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rdx
	jne	 .L7
.L0:
	popq	%rbx
	retq