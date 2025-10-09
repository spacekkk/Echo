vfill:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %edx
	jb	 .L1
	leal	-8(%rdx), %eax
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%eax, %ecx
	shrl	$3, %ecx
	addl	$1, %ecx
	movl	%ecx, %r8d
	andl	$3, %r8d
	cmpl	$24, %eax
	jae	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	andl	$-4, %ecx
	xorl	%eax, %eax
	nopl	(%rax)
.L4:
	movdqu	%xmm0, (%rdi,%rax,4)
	movdqu	%xmm0, 16(%rdi,%rax,4)
	movdqu	%xmm0, 32(%rdi,%rax,4)
	movdqu	%xmm0, 48(%rdi,%rax,4)
	movdqu	%xmm0, 64(%rdi,%rax,4)
	movdqu	%xmm0, 80(%rdi,%rax,4)
	movdqu	%xmm0, 96(%rdi,%rax,4)
	movdqu	%xmm0, 112(%rdi,%rax,4)
	addq	$32, %rax
	addq	$-4, %rcx
	jne	 .L4
.L3:
	testq	%r8, %r8
	je	 .L1
	shlq	$2, %r8
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	leaq	(,%rax,4), %rcx
	movdqu	%xmm0, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	%xmm0, (%rdi,%rcx)
	addq	$8, %rax
	addq	$-4, %r8
	jne	 .L5
.L1:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L6
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rcx
	movq	%rcx, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r10d
	andl	$3, %r10d
	cmpq	$24, %rcx
	jae	 .L7
	xorl	%ecx, %ecx
	jmp	 .L8
.L7:
	andq	$-4, %rdx
	leaq	(%rdi,%rax,4), %rbx
	addq	$112, %rbx
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L9:
	movdqu	%xmm0, -112(%rbx,%rcx,4)
	movdqu	%xmm0, -96(%rbx,%rcx,4)
	movdqu	%xmm0, -80(%rbx,%rcx,4)
	movdqu	%xmm0, -64(%rbx,%rcx,4)
	movdqu	%xmm0, -48(%rbx,%rcx,4)
	movdqu	%xmm0, -32(%rbx,%rcx,4)
	movdqu	%xmm0, -16(%rbx,%rcx,4)
	movdqu	%xmm0, (%rbx,%rcx,4)
	addq	$32, %rcx
	addq	$-4, %rdx
	jne	 .L9
.L8:
	testq	%r10, %r10
	je	 .L10
	addq	%rax, %rcx
	leaq	(%rdi,%rcx,4), %rcx
	addq	$16, %rcx
	shlq	$5, %r10
	xorl	%edx, %edx
	nop
.L11:
	movdqu	%xmm0, -16(%rcx,%rdx)
	movdqu	%xmm0, (%rcx,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r10
	jne	 .L11
.L10:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopl	(%rax)
.L6:
	movl	%esi, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L6
.L0:
	popq	%rbx
	retq