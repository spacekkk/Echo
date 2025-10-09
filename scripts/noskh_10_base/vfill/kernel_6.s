vfill:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %r8d
	andl	$-8, %r8d
	je	 .L1
	movl	%r8d, %eax
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addq	$-1, %rax
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	movl	%ecx, %r9d
	andl	$3, %r9d
	cmpq	$24, %rax
	jae	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	andq	$-4, %rcx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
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
	testq	%r9, %r9
	je	 .L5
	nop
.L6:
	leaq	(,%rax,4), %rcx
	movdqu	%xmm0, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	%xmm0, (%rdi,%rcx)
	addq	$8, %rax
	addq	$-1, %r9
	jne	 .L6
.L5:
	movl	%r8d, %eax
.L1:
	cmpl	%edx, %eax
	jge	 .L0
	cltq
	movslq	%edx, %r11
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L7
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
	jae	 .L8
	xorl	%ecx, %ecx
	jmp	 .L9
.L8:
	andq	$-4, %rdx
	leaq	(%rdi,%rax,4), %rbx
	addq	$112, %rbx
	xorl	%ecx, %ecx
	nop
.L10:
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
	jne	 .L10
.L9:
	testq	%r10, %r10
	je	 .L11
	addq	%rax, %rcx
	leaq	(%rdi,%rcx,4), %rcx
	addq	$16, %rcx
	shlq	$5, %r10
	xorl	%edx, %edx
	nop
.L12:
	movdqu	%xmm0, -16(%rcx,%rdx)
	movdqu	%xmm0, (%rcx,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r10
	jne	 .L12
.L11:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopl	(%rax)
.L7:
	movl	%esi, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L7
.L0:
	popq	%rbx
	retq