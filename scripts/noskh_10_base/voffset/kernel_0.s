voffset:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L1
	leal	-8(%rdx), %eax
	movl	%eax, %r8d
	shrl	$3, %r8d
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addl	$1, %r8d
	cmpl	$8, %eax
	jae	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L1:
	addl	%esi, (%rdi)
	cmpl	$1, %edx
	je	 .L0
	addl	%esi, 4(%rdi)
	cmpl	$2, %edx
	je	 .L0
	addl	%esi, 8(%rdi)
	cmpl	$3, %edx
	je	 .L0
	addl	%esi, 12(%rdi)
	cmpl	$4, %edx
	je	 .L0
	addl	%esi, 16(%rdi)
	cmpl	$5, %edx
	je	 .L0
	addl	%esi, 20(%rdi)
	cmpl	$6, %edx
	je	 .L0
	addl	%esi, 24(%rdi)
	jmp	 .L0
.L2:
	movl	%r8d, %ecx
	andl	$-2, %ecx
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L4:
	movdqu	(%rdi,%rax,4), %xmm1
	movdqu	16(%rdi,%rax,4), %xmm2
	movdqu	32(%rdi,%rax,4), %xmm3
	movdqu	48(%rdi,%rax,4), %xmm4
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	paddd	%xmm0, %xmm2
	movdqu	%xmm2, 16(%rdi,%rax,4)
	paddd	%xmm0, %xmm3
	movdqu	%xmm3, 32(%rdi,%rax,4)
	paddd	%xmm0, %xmm4
	movdqu	%xmm4, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %rcx
	jne	 .L4
.L3:
	testb	$1, %r8b
	jne	 .L5
	testb	$1, %dl
	jne	 .L6
.L8:
	movslq	%edx, %r11
	cmpq	%r11, %rax
	jb	 .L7
	jmp	 .L0
.L5:
	leaq	(,%rax,4), %rcx
	movdqu	(%rdi,%rax,4), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx)
	addq	$8, %rax
	testb	$1, %dl
	je	 .L8
.L6:
	leaq	(,%rax,4), %rcx
	addl	%esi, (%rdi,%rax,4)
	orq	$4, %rcx
	addl	%esi, (%rdi,%rcx)
	movslq	%edx, %r11
	cmpq	%r11, %rax
	jae	 .L0
.L7:
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L9
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L10
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%edx, %edx
	nop
.L11:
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
	jne	 .L11
	testb	$1, %r10b
	je	 .L12
.L13:
	addq	%rax, %rdx
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
.L12:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopw	(%rax,%rax)
.L9:
	addl	%esi, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L9
.L0:
	popq	%rbx
	retq
.L10:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L13
	jmp	 .L12