vneg:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%ecx, %ecx
	movl	%esi, %r11d
	cmpl	$8, %esi
	jb	 .L1
	movl	$7, %ecx
	nopw	(%rax,%rax)
.L2:
	movdqu	-28(%rdi,%rcx,4), %xmm0
	pxor	%xmm1, %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, -28(%rdi,%rcx,4)
	negl	-12(%rdi,%rcx,4)
	negl	-8(%rdi,%rcx,4)
	negl	-4(%rdi,%rcx,4)
	negl	(%rdi,%rcx,4)
	addq	$8, %rcx
	cmpq	%r11, %rcx
	jb	 .L2
	addl	$-7, %ecx
.L1:
	cmpl	%esi, %ecx
	jge	 .L0
	movl	%ecx, %ecx
	movq	%r11, %r10
	subq	%rcx, %r10
	cmpq	$8, %r10
	jb	 .L3
	movq	%r10, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L4
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rcx,4), %rax
	addq	$48, %rax
	xorl	%esi, %esi
	nopl	(%rax)
.L5:
	movdqu	-48(%rax,%rsi,4), %xmm0
	movdqu	-32(%rax,%rsi,4), %xmm1
	movdqu	-16(%rax,%rsi,4), %xmm2
	movdqu	(%rax,%rsi,4), %xmm3
	pxor	%xmm4, %xmm4
	psubd	%xmm0, %xmm4
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm4, -48(%rax,%rsi,4)
	movdqu	%xmm0, -32(%rax,%rsi,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm2, %xmm0
	pxor	%xmm1, %xmm1
	psubd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%rax,%rsi,4)
	movdqu	%xmm1, (%rax,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rdx
	jne	 .L5
	testb	$1, %r9b
	je	 .L6
.L7:
	addq	%rcx, %rsi
	movdqu	(%rdi,%rsi,4), %xmm0
	movdqu	16(%rdi,%rsi,4), %xmm1
	pxor	%xmm2, %xmm2
	pxor	%xmm3, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm1, %xmm2
	movdqu	%xmm3, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
.L6:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rcx
	nop
.L3:
	negl	(%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r11
	jne	 .L3
.L0:
	retq
.L4:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L7
	jmp	 .L6