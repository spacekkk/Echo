add:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %eax
	andl	$-8, %eax
	jle	 .L1
	movl	%eax, %ecx
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%eax, %eax
	nopl	(%rax)
.L2:
	movdqu	(%rdi,%rax,4), %xmm1
	movdqu	16(%rdi,%rax,4), %xmm2
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	paddd	%xmm0, %xmm2
	movdqu	%xmm2, 16(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%rcx, %rax
	jb	 .L2
	cmpl	%edx, %eax
	jl	 .L3
	jmp	 .L0
.L1:
	xorl	%eax, %eax
	cmpl	%edx, %eax
	jge	 .L0
.L3:
	movl	%eax, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L5
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L6:
	movdqu	-48(%rbx,%rdx,4), %xmm1
	movdqu	-32(%rbx,%rdx,4), %xmm2
	movdqu	-16(%rbx,%rdx,4), %xmm3
	movdqu	(%rbx,%rdx,4), %xmm4
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, -48(%rbx,%rdx,4)
	movdqu	%xmm2, -32(%rbx,%rdx,4)
	paddd	%xmm0, %xmm3
	paddd	%xmm0, %xmm4
	movdqu	%xmm3, -16(%rbx,%rdx,4)
	movdqu	%xmm4, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L6
	testb	$1, %r10b
	je	 .L7
.L8:
	addq	%rax, %rdx
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
.L7:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopw	(%rax,%rax)
.L4:
	addl	%esi, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L4
.L0:
	popq	%rbx
	retq
.L5:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L8
	jmp	 .L7