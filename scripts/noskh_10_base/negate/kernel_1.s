negate:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %ecx
	andl	$-8, %ecx
	je	 .L1
	movl	%ecx, %ecx
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L2:
	negl	(%rdi,%rax,4)
	movdqu	4(%rdi,%rax,4), %xmm0
	pxor	%xmm1, %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, 4(%rdi,%rax,4)
	negl	20(%rdi,%rax,4)
	negl	24(%rdi,%rax,4)
	negl	28(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%rcx, %rax
	jb	 .L2
.L1:
	cmpl	%esi, %eax
	jge	 .L0
	movl	%eax, %ecx
	notl	%eax
	addl	%esi, %eax
	cmpl	$7, %eax
	jb	 .L3
	addq	$1, %rax
	movq	%rax, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rdx
	movq	%rdx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rdx, %rdx
	je	 .L4
	movq	%r9, %r10
	andq	$-2, %r10
	leaq	(%rdi,%rcx,4), %r11
	addq	$48, %r11
	xorl	%edx, %edx
	nopw	(%rax,%rax)
.L5:
	movdqu	-48(%r11,%rdx,4), %xmm0
	movdqu	-32(%r11,%rdx,4), %xmm1
	movdqu	-16(%r11,%rdx,4), %xmm2
	movdqu	(%r11,%rdx,4), %xmm3
	pxor	%xmm4, %xmm4
	psubd	%xmm0, %xmm4
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm4, -48(%r11,%rdx,4)
	movdqu	%xmm0, -32(%r11,%rdx,4)
	pxor	%xmm0, %xmm0
	psubd	%xmm2, %xmm0
	pxor	%xmm1, %xmm1
	psubd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%r11,%rdx,4)
	movdqu	%xmm1, (%r11,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %r10
	jne	 .L5
	testb	$1, %r9b
	je	 .L6
.L7:
	addq	%rcx, %rdx
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	pxor	%xmm2, %xmm2
	pxor	%xmm3, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm1, %xmm2
	movdqu	%xmm3, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
.L6:
	cmpq	%r8, %rax
	je	 .L0
	addq	%r8, %rcx
	nopw	(%rax,%rax)
.L3:
	negl	(%rdi,%rcx,4)
	addq	$1, %rcx
	cmpl	%esi, %ecx
	jl	 .L3
.L0:
	retq
.L4:
	xorl	%edx, %edx
	testb	$1, %r9b
	jne	 .L7
	jmp	 .L6