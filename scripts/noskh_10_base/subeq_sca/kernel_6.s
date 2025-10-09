subeq_sca:
	.cfi_startproc
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	andl	$-8, %r8d
	je	 .L1
	movl	%r8d, %eax
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addq	$-1, %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	cmpq	$7, %rax
	jne	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	movq	%r9, %rcx
	andq	$-2, %rcx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L4:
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
	jne	 .L4
.L3:
	testb	$1, %r9b
	je	 .L1
	leaq	(,%rax,4), %rcx
	movdqu	(%rdi,%rax,4), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx)
.L1:
	cmpl	%edx, %r8d
	jge	 .L0
	movslq	%r8d, %rax
	movslq	%edx, %r11
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L5
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L6
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%edx, %edx
	nop
.L7:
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
	jne	 .L7
	testb	$1, %r10b
	je	 .L8
.L9:
	addq	%rax, %rdx
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
.L8:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopw	(%rax,%rax)
.L5:
	subl	%esi, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L5
.L0:
	popq	%rbx
	retq
.L6:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L9
	jmp	 .L8