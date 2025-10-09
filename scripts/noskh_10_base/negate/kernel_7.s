negate:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %ecx
	shrl	$3, %ecx
	xorl	%eax, %eax
	cmpl	$8, %esi
	cmovael	%ecx, %eax
	leal	(,%rax,8), %r11d
	testl	%eax, %eax
	je	 .L1
	movl	%eax, %r8d
	cmpl	$1, %eax
	jne	 .L2
	xorl	%edx, %edx
	jmp	 .L3
.L2:
	movl	%r8d, %ecx
	andl	$-2, %ecx
	xorl	%edx, %edx
	nopl	(%rax)
.L4:
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	movdqu	32(%rdi,%rdx,4), %xmm2
	movdqu	48(%rdi,%rdx,4), %xmm3
	pxor	%xmm4, %xmm4
	psubd	%xmm0, %xmm4
	movdqu	%xmm4, (%rdi,%rdx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, 16(%rdi,%rdx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm2, %xmm0
	movdqu	%xmm0, 32(%rdi,%rdx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm3, %xmm0
	movdqu	%xmm0, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L4
.L3:
	testb	$1, %r8b
	je	 .L1
	leaq	(,%rdx,4), %rax
	movdqu	(%rdi,%rdx,4), %xmm0
	pxor	%xmm1, %xmm1
	pxor	%xmm2, %xmm2
	psubd	%xmm0, %xmm2
	movdqu	%xmm2, (%rdi,%rdx,4)
	orq	$16, %rax
	movdqu	(%rdi,%rax), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax)
.L1:
	cmpl	%esi, %r11d
	jge	 .L0
	movl	%r11d, %r10d
	notl	%r10d
	addl	%esi, %r10d
	cmpl	$7, %r10d
	jb	 .L5
	addq	$1, %r10
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L6
	movq	%r9, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%r11,4), %rax
	addq	$48, %rax
	xorl	%edx, %edx
	nop
.L7:
	movdqu	-48(%rax,%rdx,4), %xmm0
	movdqu	-32(%rax,%rdx,4), %xmm1
	movdqu	-16(%rax,%rdx,4), %xmm2
	movdqu	(%rax,%rdx,4), %xmm3
	pxor	%xmm4, %xmm4
	psubd	%xmm0, %xmm4
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm4, -48(%rax,%rdx,4)
	movdqu	%xmm0, -32(%rax,%rdx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm2, %xmm0
	pxor	%xmm1, %xmm1
	psubd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%rax,%rdx,4)
	movdqu	%xmm1, (%rax,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L9:
	addq	%r11, %rdx
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	pxor	%xmm2, %xmm2
	pxor	%xmm3, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm1, %xmm2
	movdqu	%xmm3, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
.L8:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %r11
	nop
.L5:
	negl	(%rdi,%r11,4)
	addq	$1, %r11
	cmpl	%esi, %r11d
	jl	 .L5
.L0:
	retq
.L6:
	xorl	%edx, %edx
	testb	$1, %r9b
	jne	 .L9
	jmp	 .L8