sum_elts:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %edx
	movl	$0, %ecx
	andl	$-8, %edx
	je	 .L2
	movl	%edx, %eax
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpq	$7, %rax
	jne	 .L3
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	jmp	 .L4
.L1:
	xorl	%ecx, %ecx
	jmp	 .L2
.L3:
	movabsq	$4611686018427387900, %r9
	orq	$2, %r9
	andq	%r8, %r9
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L5:
	movdqu	(%rdi,%rcx,4), %xmm0
	movdqu	16(%rdi,%rcx,4), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	32(%rdi,%rcx,4), %xmm0
	movdqu	48(%rdi,%rcx,4), %xmm2
	paddd	%xmm0, %xmm2
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %edx
	addl	%eax, %edx
	pshufd	$238, %xmm2, %xmm0
	paddd	%xmm2, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	addl	%edx, %eax
	addq	$16, %rcx
	addq	$-2, %r9
	jne	 .L5
.L4:
	testb	$1, %r8b
	je	 .L2
	movdqu	(%rdi,%rcx,4), %xmm0
	movdqu	16(%rdi,%rcx,4), %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %edx
	addl	%edx, %eax
	addq	$8, %rcx
.L2:
	cmpl	%esi, %ecx
	jge	 .L0
	movl	%ecx, %ecx
	movl	%esi, %r11d
	movq	%r11, %r9
	subq	%rcx, %r9
	cmpq	$8, %r9
	jb	 .L6
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %r10d
	andl	$3, %r10d
	cmpq	$24, %rdx
	jae	 .L7
	pxor	%xmm1, %xmm1
	xorl	%esi, %esi
	jmp	 .L8
.L7:
	andq	$-4, %rax
	leaq	(%rdi,%rcx,4), %rdx
	addq	$112, %rdx
	pxor	%xmm1, %xmm1
	xorl	%esi, %esi
	nopl	(%rax,%rax)
.L9:
	movdqu	-112(%rdx,%rsi,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-96(%rdx,%rsi,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	-80(%rdx,%rsi,4), %xmm1
	movdqu	-64(%rdx,%rsi,4), %xmm3
	movdqu	-48(%rdx,%rsi,4), %xmm4
	paddd	%xmm1, %xmm4
	paddd	%xmm2, %xmm4
	movdqu	-32(%rdx,%rsi,4), %xmm2
	paddd	%xmm3, %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-16(%rdx,%rsi,4), %xmm0
	paddd	%xmm4, %xmm0
	movdqu	(%rdx,%rsi,4), %xmm1
	paddd	%xmm2, %xmm1
	addq	$32, %rsi
	addq	$-4, %rax
	jne	 .L9
.L8:
	testq	%r10, %r10
	je	 .L10
	addq	%rcx, %rsi
	leaq	(%rdi,%rsi,4), %rax
	addq	$16, %rax
	shlq	$5, %r10
	xorl	%edx, %edx
	nop
.L11:
	movdqu	-16(%rax,%rdx), %xmm2
	paddd	%xmm2, %xmm0
	movdqu	(%rax,%rdx), %xmm2
	paddd	%xmm2, %xmm1
	addq	$32, %rdx
	cmpq	%rdx, %r10
	jne	 .L11
.L10:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rcx
	nop
.L6:
	addl	(%rdi,%rcx,4), %eax
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L6
.L0:
	retq