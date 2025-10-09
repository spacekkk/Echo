subeq_sca:
	.cfi_startproc
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	xorl	%r9d, %r9d
	cmpl	$9, %esi
	cmovael	%eax, %r9d
	testl	%r9d, %r9d
	je	 .L1
	movl	%r9d, %eax
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	addq	$-8, %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L2
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%ecx, %ecx
	nop
.L3:
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	movdqu	32(%rdi,%rcx,4), %xmm3
	movdqu	48(%rdi,%rcx,4), %xmm4
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rcx,4)
	movdqu	%xmm2, 16(%rdi,%rcx,4)
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm4
	movdqu	%xmm3, 32(%rdi,%rcx,4)
	movdqu	%xmm4, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rax
	jne	 .L3
	testb	$1, %r8b
	je	 .L1
.L8:
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rcx,4)
	movdqu	%xmm2, 16(%rdi,%rcx,4)
.L1:
	cmpl	%esi, %r9d
	jge	 .L0
	movslq	%r9d, %rax
	movslq	%esi, %r11
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	movq	%r9, %r8
	andq	$-8, %r8
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L5
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nop
.L6:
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
	addq	$-2, %rcx
	jne	 .L6
	testb	$1, %r10b
	je	 .L7
.L9:
	addq	%rax, %rsi
	movdqu	(%rdi,%rsi,4), %xmm1
	movdqu	16(%rdi,%rsi,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rsi,4)
	movdqu	%xmm2, 16(%rdi,%rsi,4)
.L7:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	nopw	(%rax,%rax)
.L4:
	subl	%edx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L4
.L0:
	popq	%rbx
	retq
.L2:
	xorl	%ecx, %ecx
	testb	$1, %r8b
	jne	 .L8
	jmp	 .L1
.L5:
	xorl	%esi, %esi
	testb	$1, %r10b
	jne	 .L9
	jmp	 .L7