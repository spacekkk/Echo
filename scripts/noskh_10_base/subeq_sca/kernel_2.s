subeq_sca:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %eax
	andl	$-8, %eax
	je	 .L2
	movl	%eax, %eax
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$7, %rax
	jne	 .L3
	xorl	%eax, %eax
	jmp	 .L4
.L1:
	subl	%esi, (%rdi)
	cmpl	$1, %edx
	je	 .L0
	subl	%esi, 4(%rdi)
	cmpl	$2, %edx
	je	 .L0
	subl	%esi, 8(%rdi)
	cmpl	$3, %edx
	je	 .L0
	subl	%esi, 12(%rdi)
	cmpl	$4, %edx
	je	 .L0
	subl	%esi, 16(%rdi)
	cmpl	$5, %edx
	je	 .L0
	subl	%esi, 20(%rdi)
	cmpl	$6, %edx
	je	 .L0
	subl	%esi, 24(%rdi)
	jmp	 .L0
.L2:
	xorl	%eax, %eax
	jmp	 .L5
.L3:
	movq	%r8, %rcx
	andq	$-2, %rcx
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L6:
	movdqu	(%rdi,%rax,4), %xmm1
	movdqu	16(%rdi,%rax,4), %xmm2
	movdqu	32(%rdi,%rax,4), %xmm3
	movdqu	48(%rdi,%rax,4), %xmm4
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	psubd	%xmm0, %xmm2
	movdqu	%xmm2, 16(%rdi,%rax,4)
	psubd	%xmm0, %xmm3
	movdqu	%xmm3, 32(%rdi,%rax,4)
	psubd	%xmm0, %xmm4
	movdqu	%xmm4, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %rcx
	jne	 .L6
.L4:
	testb	$1, %r8b
	je	 .L5
	leaq	(,%rax,4), %rcx
	movdqu	(%rdi,%rax,4), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx)
	addq	$8, %rax
.L5:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L7
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L8
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%edx, %edx
.L9:
	movdqu	-48(%rbx,%rdx,4), %xmm1
	movdqu	-32(%rbx,%rdx,4), %xmm2
	movdqu	-16(%rbx,%rdx,4), %xmm3
	movdqu	(%rbx,%rdx,4), %xmm4
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, -48(%rbx,%rdx,4)
	movdqu	%xmm2, -32(%rbx,%rdx,4)
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm4
	movdqu	%xmm3, -16(%rbx,%rdx,4)
	movdqu	%xmm4, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L9
	testb	$1, %r10b
	je	 .L10
.L11:
	addq	%rax, %rdx
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
.L10:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopw	(%rax,%rax)
.L7:
	subl	%esi, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L7
.L0:
	popq	%rbx
	retq
.L8:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L11
	jmp	 .L10