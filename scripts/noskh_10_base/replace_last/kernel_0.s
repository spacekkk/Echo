replace_last:
	.cfi_startproc
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	leal	-1(%rsi), %eax
	movl	(%rdi,%rax,4), %r10d
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %eax
	addq	$-1, %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movd	%r10d, %xmm0
	cmpq	$7, %rax
	jne	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
.L1:
	xorl	%ecx, %ecx
	jmp	 .L4
.L2:
	movabsq	$4611686018427387900, %rax
	orq	$2, %rax
	andq	%rdx, %rax
	pshufd	$0, %xmm0, %xmm1
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movdqu	%xmm1, (%rdi,%rcx,4)
	movdqu	%xmm1, 16(%rdi,%rcx,4)
	movdqu	%xmm1, 32(%rdi,%rcx,4)
	movdqu	%xmm1, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rax
	jne	 .L5
.L3:
	testb	$1, %dl
	je	 .L4
	leaq	(,%rcx,4), %rax
	pshufd	$0, %xmm0, %xmm0
	movdqu	%xmm0, (%rdi,%rcx,4)
	orq	$16, %rax
	movdqu	%xmm0, (%rdi,%rax)
	addq	$8, %rcx
.L4:
	movslq	%esi, %rdx
	cmpq	%rdx, %rcx
	jge	 .L0
	movq	%rdx, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L6
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	movl	%esi, %r11d
	andl	$3, %r11d
	cmpq	$24, %rax
	jae	 .L7
	xorl	%eax, %eax
	jmp	 .L8
.L7:
	andq	$-4, %rsi
	leaq	(%rdi,%rcx,4), %rbx
	addq	$112, %rbx
	xorl	%eax, %eax
.L9:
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
	jne	 .L9
.L8:
	testq	%r11, %r11
	je	 .L10
	addq	%rcx, %rax
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r11
	xorl	%esi, %esi
	nop
.L11:
	movdqu	%xmm0, -16(%rax,%rsi)
	movdqu	%xmm0, (%rax,%rsi)
	addq	$32, %rsi
	cmpq	%rsi, %r11
	jne	 .L11
.L10:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rcx
	nopl	(%rax)
.L6:
	movl	%r10d, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rdx
	jne	 .L6
.L0:
	popq	%rbx
	retq