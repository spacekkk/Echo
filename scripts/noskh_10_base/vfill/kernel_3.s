vfill:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	cmpl	$7, %edx
	ja	 .L1
	movl	%esi, (%rdi)
	cmpl	$1, %edx
	je	 .L0
	movl	%esi, 4(%rdi)
	cmpl	$2, %edx
	je	 .L0
	movl	%esi, 8(%rdi)
	cmpl	$3, %edx
	je	 .L0
	movl	%esi, 12(%rdi)
	cmpl	$4, %edx
	je	 .L0
	movl	%esi, 16(%rdi)
	cmpl	$5, %edx
	je	 .L0
	movl	%esi, 20(%rdi)
	cmpl	$6, %edx
	je	 .L0
	movl	%esi, 24(%rdi)
	popq	%rbx
	retq
.L1:
	movl	%edx, %eax
	andl	$-8, %eax
	je	 .L2
	movl	%eax, %eax
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addq	$-1, %rax
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	movl	%ecx, %r8d
	andl	$3, %r8d
	cmpq	$24, %rax
	jae	 .L3
	xorl	%eax, %eax
	jmp	 .L4
.L2:
	xorl	%eax, %eax
	jmp	 .L5
.L3:
	andq	$-4, %rcx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L6:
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
	jne	 .L6
.L4:
	testq	%r8, %r8
	je	 .L5
	nop
.L7:
	leaq	(,%rax,4), %rcx
	movdqu	%xmm0, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	%xmm0, (%rdi,%rcx)
	addq	$8, %rax
	addq	$-1, %r8
	jne	 .L7
.L5:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L8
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
	jae	 .L9
	xorl	%ecx, %ecx
	jmp	 .L10
.L9:
	andq	$-4, %rdx
	leaq	(%rdi,%rax,4), %rbx
	addq	$112, %rbx
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L11:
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
	jne	 .L11
.L10:
	testq	%r10, %r10
	je	 .L12
	addq	%rax, %rcx
	leaq	(%rdi,%rcx,4), %rcx
	addq	$16, %rcx
	shlq	$5, %r10
	xorl	%edx, %edx
	nop
.L13:
	movdqu	%xmm0, -16(%rcx,%rdx)
	movdqu	%xmm0, (%rcx,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r10
	jne	 .L13
.L12:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopl	(%rax)
.L8:
	movl	%esi, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L8
.L0:
	popq	%rbx
	retq