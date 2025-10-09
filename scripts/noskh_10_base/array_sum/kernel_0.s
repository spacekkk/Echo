array_sum:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L2:
	movl	%esi, %ecx
	movdqu	(%rdi), %xmm0
	movdqu	16(%rdi), %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %edx
	addl	%edx, %eax
	leal	-8(%rcx), %esi
	addq	$32, %rdi
	cmpl	$15, %ecx
	ja	 .L2
	testl	%esi, %esi
	je	 .L0
.L1:
	cmpl	$1, %esi
	movl	%esi, %r9d
	adcl	$-1, %r9d
	cmpl	$7, %r9d
	jb	 .L3
	addq	$1, %r9
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%eax, %xmm0
	leaq	-8(%r8), %rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %ecx
	andl	$3, %ecx
	cmpq	$24, %rdx
	jae	 .L4
	pxor	%xmm1, %xmm1
	xorl	%edx, %edx
	jmp	 .L5
.L4:
	andq	$-4, %rax
	pxor	%xmm1, %xmm1
	xorl	%edx, %edx
	nopw	(%rax,%rax)
.L6:
	movdqu	(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	32(%rdi,%rdx,4), %xmm1
	movdqu	48(%rdi,%rdx,4), %xmm3
	movdqu	64(%rdi,%rdx,4), %xmm4
	paddd	%xmm1, %xmm4
	paddd	%xmm2, %xmm4
	movdqu	80(%rdi,%rdx,4), %xmm2
	paddd	%xmm3, %xmm2
	paddd	%xmm0, %xmm2
	movdqu	96(%rdi,%rdx,4), %xmm0
	paddd	%xmm4, %xmm0
	movdqu	112(%rdi,%rdx,4), %xmm1
	paddd	%xmm2, %xmm1
	addq	$32, %rdx
	addq	$-4, %rax
	jne	 .L6
.L5:
	testq	%rcx, %rcx
	je	 .L7
	leaq	(%rdi,%rdx,4), %rax
	addq	$16, %rax
	shlq	$5, %rcx
	xorl	%edx, %edx
	nopl	(%rax)
.L8:
	movdqu	-16(%rax,%rdx), %xmm2
	paddd	%xmm2, %xmm0
	movdqu	(%rax,%rdx), %xmm2
	paddd	%xmm2, %xmm1
	addq	$32, %rdx
	cmpq	%rdx, %rcx
	jne	 .L8
.L7:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r8, %r9
	je	 .L0
	subl	%r8d, %esi
	leaq	(%rdi,%r8,4), %rdi
.L3:
	addl	$1, %esi
nopw	%cs:(%rax,%rax)
	nop
.L9:
	addl	(%rdi), %eax
	addq	$4, %rdi
	addl	$-1, %esi
	cmpl	$1, %esi
	ja	 .L9
.L0:
	retq