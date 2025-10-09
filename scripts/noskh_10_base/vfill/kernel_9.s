vfill:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	movl	%edx, %r11d
	cmpl	$8, %edx
	jb	 .L1
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%eax, %eax
	nop
.L2:
	movq	%rax, %rcx
	addq	$8, %rax
	movdqu	%xmm0, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
	addq	$16, %rcx
	cmpq	%r11, %rcx
	jbe	 .L2
.L1:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %ecx
	movq	%r11, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L3
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r10d
	andl	$3, %r10d
	cmpq	$24, %rax
	jae	 .L4
	xorl	%eax, %eax
	jmp	 .L5
.L4:
	andq	$-4, %rdx
	leaq	(%rdi,%rcx,4), %rbx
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
	addq	$-4, %rdx
	jne	 .L6
.L5:
	testq	%r10, %r10
	je	 .L7
	addq	%rcx, %rax
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r10
	xorl	%edx, %edx
	nop
.L8:
	movdqu	%xmm0, -16(%rax,%rdx)
	movdqu	%xmm0, (%rax,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r10
	jne	 .L8
.L7:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rcx
	nopl	(%rax)
.L3:
	movl	%esi, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L3
.L0:
	popq	%rbx
	retq