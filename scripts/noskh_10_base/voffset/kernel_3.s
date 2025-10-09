voffset:
	.cfi_startproc
	pushq	%rbx
	testq	%rsi, %rsi
	je	 .L0
	cmpq	$8, %rsi
	jb	 .L1
	movq	%rsi, %rax
	andq	$-8, %rax
	je	 .L2
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	movd	%edx, %xmm0
	cmpq	$7, %rax
	jne	 .L3
	xorl	%eax, %eax
	jmp	 .L4
.L1:
	addl	%edx, (%rdi)
	cmpq	$1, %rsi
	je	 .L0
	addl	%edx, 4(%rdi)
	cmpq	$2, %rsi
	je	 .L0
	addl	%edx, 8(%rdi)
	cmpq	$3, %rsi
	je	 .L0
	addl	%edx, 12(%rdi)
	cmpq	$4, %rsi
	je	 .L0
	addl	%edx, 16(%rdi)
	cmpq	$5, %rsi
	je	 .L0
	addl	%edx, 20(%rdi)
	cmpq	$6, %rsi
	je	 .L0
	addl	%edx, 24(%rdi)
	jmp	 .L0
.L2:
	xorl	%eax, %eax
	jmp	 .L5
.L3:
	movq	%r8, %rcx
	andq	$-2, %rcx
	pshufd	$0, %xmm0, %xmm1
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	32(%rdi,%rax,4), %xmm4
	movdqu	48(%rdi,%rax,4), %xmm5
	paddd	%xmm1, %xmm2
	movdqu	%xmm2, (%rdi,%rax,4)
	paddd	%xmm1, %xmm3
	movdqu	%xmm3, 16(%rdi,%rax,4)
	paddd	%xmm1, %xmm4
	movdqu	%xmm4, 32(%rdi,%rax,4)
	paddd	%xmm1, %xmm5
	movdqu	%xmm5, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %rcx
	jne	 .L6
.L4:
	testb	$1, %r8b
	je	 .L5
	leaq	(,%rax,4), %rcx
	movdqu	(%rdi,%rax,4), %xmm1
	pshufd	$0, %xmm0, %xmm0
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx)
	addq	$8, %rax
.L5:
	testb	$7, %sil
	je	 .L0
	cmpq	%rsi, %rax
	jae	 .L0
	movq	%rsi, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L7
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L8
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L9:
	movdqu	-48(%rbx,%rcx,4), %xmm1
	movdqu	-32(%rbx,%rcx,4), %xmm2
	movdqu	-16(%rbx,%rcx,4), %xmm3
	movdqu	(%rbx,%rcx,4), %xmm4
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, -48(%rbx,%rcx,4)
	movdqu	%xmm2, -32(%rbx,%rcx,4)
	paddd	%xmm0, %xmm3
	paddd	%xmm0, %xmm4
	movdqu	%xmm3, -16(%rbx,%rcx,4)
	movdqu	%xmm4, (%rbx,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r11
	jne	 .L9
	testb	$1, %r10b
	je	 .L10
.L11:
	addq	%rax, %rcx
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rcx,4)
	movdqu	%xmm2, 16(%rdi,%rcx,4)
.L10:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopw	(%rax,%rax)
.L7:
	addl	%edx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %rsi
	jne	 .L7
.L0:
	popq	%rbx
	retq
.L8:
	xorl	%ecx, %ecx
	testb	$1, %r10b
	jne	 .L11
	jmp	 .L10