array_sum:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	movl	$0, %r9d
	cmpl	$8, %esi
	jb	 .L1
	leal	-8(%rsi), %eax
	movl	%eax, %r8d
	shrl	$3, %r8d
	addl	$1, %r8d
	cmpl	$8, %eax
	jae	 .L2
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%edx, %edx
	xorl	%eax, %eax
	nopl	(%rax)
.L4:
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	32(%rdi,%rdx,4), %xmm0
	movdqu	48(%rdi,%rdx,4), %xmm2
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
	addq	$16, %rdx
	addq	$-2, %r9
	jne	 .L4
.L3:
	testb	$1, %r8b
	je	 .L5
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	addl	%ecx, %eax
.L5:
	movl	%esi, %r9d
	andl	$-8, %r9d
.L1:
	cmpl	%esi, %r9d
	jge	 .L0
	movl	%r9d, %ecx
	notl	%r9d
	addl	%esi, %r9d
	cmpl	$7, %r9d
	jb	 .L6
	addq	$1, %r9
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rax
	movq	%rax, %r11
	shrq	$3, %r11
	addq	$1, %r11
	movl	%r11d, %r10d
	andl	$3, %r10d
	cmpq	$24, %rax
	jae	 .L7
	pxor	%xmm1, %xmm1
	xorl	%edx, %edx
	jmp	 .L8
.L7:
	andq	$-4, %r11
	leaq	(%rdi,%rcx,4), %rax
	addq	$112, %rax
	pxor	%xmm1, %xmm1
	xorl	%edx, %edx
	nop
.L9:
	movdqu	-112(%rax,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-96(%rax,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	-80(%rax,%rdx,4), %xmm1
	movdqu	-64(%rax,%rdx,4), %xmm3
	movdqu	-48(%rax,%rdx,4), %xmm4
	paddd	%xmm1, %xmm4
	paddd	%xmm2, %xmm4
	movdqu	-32(%rax,%rdx,4), %xmm2
	paddd	%xmm3, %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-16(%rax,%rdx,4), %xmm0
	paddd	%xmm4, %xmm0
	movdqu	(%rax,%rdx,4), %xmm1
	paddd	%xmm2, %xmm1
	addq	$32, %rdx
	addq	$-4, %r11
	jne	 .L9
.L8:
	testq	%r10, %r10
	je	 .L10
	addq	%rcx, %rdx
	leaq	(%rdi,%rdx,4), %rax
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
	cmpl	%esi, %ecx
	jl	 .L6
.L0:
	retq