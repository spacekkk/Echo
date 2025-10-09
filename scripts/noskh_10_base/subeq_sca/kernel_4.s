subeq_sca:
	.cfi_startproc
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	leal	-8(%rsi), %eax
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%eax, %r8d
	shrl	$3, %r8d
	addl	$1, %r8d
	cmpl	$8, %eax
	jae	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L1:
	subl	%edx, (%rdi)
	cmpl	$1, %esi
	je	 .L0
	subl	%edx, 4(%rdi)
	cmpl	$2, %esi
	je	 .L0
	subl	%edx, 8(%rdi)
	cmpl	$3, %esi
	je	 .L0
	subl	%edx, 12(%rdi)
	cmpl	$4, %esi
	je	 .L0
	subl	%edx, 16(%rdi)
	cmpl	$5, %esi
	je	 .L0
	subl	%edx, 20(%rdi)
	cmpl	$6, %esi
	je	 .L0
	subl	%edx, 24(%rdi)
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
	testb	$1, %r8b
	je	 .L5
	leaq	(,%rax,4), %rcx
	movdqu	(%rdi,%rax,4), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax,4)
	orq	$16, %rcx
	movdqu	(%rdi,%rcx), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx)
	addq	$8, %rax
.L5:
	movl	%esi, %ecx
	subl	%eax, %ecx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%eax, %r8d
	andl	$-8, %r8d
	notl	%eax
	addl	%esi, %eax
	cmpl	$7, %eax
	jb	 .L6
	addq	$1, %rax
	movq	%rax, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rsi
	movq	%rsi, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rsi, %rsi
	je	 .L7
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	(%rdi,%r8,4), %rbx
	addq	$48, %rbx
	xorl	%esi, %esi
	nop
.L8:
	movdqu	-48(%rbx,%rsi,4), %xmm1
	movdqu	-32(%rbx,%rsi,4), %xmm2
	movdqu	-16(%rbx,%rsi,4), %xmm3
	movdqu	(%rbx,%rsi,4), %xmm4
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, -48(%rbx,%rsi,4)
	movdqu	%xmm2, -32(%rbx,%rsi,4)
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm4
	movdqu	%xmm3, -16(%rbx,%rsi,4)
	movdqu	%xmm4, (%rbx,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %r11
	jne	 .L8
	testb	$1, %r10b
	je	 .L9
.L11:
	addq	%r8, %rsi
	movdqu	(%rdi,%rsi,4), %xmm1
	movdqu	16(%rdi,%rsi,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
.L9:
	cmpq	%r9, %rax
	je	 .L0
	addq	%r9, %r8
	subl	%r9d, %ecx
.L6:
	leaq	(%rdi,%r8,4), %rax
	addl	$1, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L10:
	subl	%edx, (%rax)
	addq	$4, %rax
	addl	$-1, %ecx
	cmpl	$1, %ecx
	ja	 .L10
.L0:
	popq	%rbx
	retq
.L7:
	xorl	%esi, %esi
	testb	$1, %r10b
	jne	 .L11
	jmp	 .L9