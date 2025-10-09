sum_elts:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %edx
	shrl	$3, %edx
	cmpl	$1, %edx
	jne	 .L2
	xorl	%r11d, %r11d
	xorl	%eax, %eax
	jmp	 .L3
.L1:
	xorl	%r11d, %r11d
	cmpl	%esi, %r11d
	jl	 .L4
	jmp	 .L0
.L2:
	andl	$-2, %edx
	xorl	%r11d, %r11d
	xorl	%eax, %eax
	nopl	(%rax)
.L5:
	movdqu	(%rdi,%r11,4), %xmm0
	movdqu	16(%rdi,%r11,4), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	32(%rdi,%r11,4), %xmm0
	movdqu	48(%rdi,%r11,4), %xmm2
	paddd	%xmm0, %xmm2
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	addl	%eax, %ecx
	pshufd	$238, %xmm2, %xmm0
	paddd	%xmm2, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	addl	%ecx, %eax
	addq	$16, %r11
	addl	$-2, %edx
	jne	 .L5
.L3:
	testb	$8, %sil
	je	 .L6
	movdqu	(%rdi,%r11,4), %xmm0
	movdqu	16(%rdi,%r11,4), %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	addl	%ecx, %eax
	addq	$8, %r11
.L6:
	andl	$7, %esi
	movl	%r11d, %ecx
	andl	$-8, %ecx
	leaq	(%rdi,%rcx,4), %rdi
	cmpl	%esi, %r11d
	jge	 .L0
.L4:
	movl	%r11d, %edx
	notl	%r11d
	addl	%esi, %r11d
	cmpl	$7, %r11d
	jb	 .L7
	addq	$1, %r11
	movq	%r11, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	movl	%r10d, %r9d
	andl	$3, %r9d
	cmpq	$24, %rax
	jae	 .L8
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	jmp	 .L9
.L8:
	andq	$-4, %r10
	leaq	(%rdi,%rdx,4), %rcx
	addq	$112, %rcx
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	nopl	(%rax)
.L10:
	movdqu	-112(%rcx,%rax,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-96(%rcx,%rax,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	-80(%rcx,%rax,4), %xmm1
	movdqu	-64(%rcx,%rax,4), %xmm3
	movdqu	-48(%rcx,%rax,4), %xmm4
	paddd	%xmm1, %xmm4
	paddd	%xmm2, %xmm4
	movdqu	-32(%rcx,%rax,4), %xmm2
	paddd	%xmm3, %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-16(%rcx,%rax,4), %xmm0
	paddd	%xmm4, %xmm0
	movdqu	(%rcx,%rax,4), %xmm1
	paddd	%xmm2, %xmm1
	addq	$32, %rax
	addq	$-4, %r10
	jne	 .L10
.L9:
	testq	%r9, %r9
	je	 .L11
	addq	%rdx, %rax
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r9
	xorl	%ecx, %ecx
	nop
.L12:
	movdqu	-16(%rax,%rcx), %xmm2
	paddd	%xmm2, %xmm0
	movdqu	(%rax,%rcx), %xmm2
	paddd	%xmm2, %xmm1
	addq	$32, %rcx
	cmpq	%rcx, %r9
	jne	 .L12
.L11:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r11
	je	 .L0
	addq	%r8, %rdx
	nop
.L7:
	addl	(%rdi,%rdx,4), %eax
	addq	$1, %rdx
	cmpl	%edx, %esi
	jg	 .L7
.L0:
	retq