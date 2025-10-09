pluseq:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %edx
	jb	 .L1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movl	(%rsi,%rax,4), %ecx
	addl	%ecx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	addl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	addl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	addl	%ecx, 12(%rdi,%rax,4)
	movl	16(%rsi,%rax,4), %ecx
	addl	%ecx, 16(%rdi,%rax,4)
	movl	20(%rsi,%rax,4), %ecx
	addl	%ecx, 20(%rdi,%rax,4)
	movl	24(%rsi,%rax,4), %ecx
	addl	%ecx, 24(%rdi,%rax,4)
	movl	28(%rsi,%rax,4), %ecx
	addl	%ecx, 28(%rdi,%rax,4)
	movl	%edx, %ecx
	leal	-8(%rcx), %edx
	addq	$8, %rax
	cmpl	$15, %ecx
	ja	 .L2
	testl	%edx, %edx
	je	 .L0
.L1:
	cmpl	$1, %edx
	movl	%edx, %r9d
	adcl	$-1, %r9d
	cmpl	$7, %r9d
	jb	 .L3
	cmpl	$1, %edx
	movl	%edx, %ecx
	adcl	$-1, %ecx
	leaq	(%rdi,%rax,4), %r8
	addq	%rax, %rcx
	leaq	(%rsi,%rcx,4), %rbx
	addq	$4, %rbx
	cmpq	%rbx, %r8
	jae	 .L4
	leaq	(%rdi,%rcx,4), %rcx
	addq	$4, %rcx
	leaq	(%rsi,%rax,4), %rbx
	cmpq	%rcx, %rbx
	jb	 .L3
.L4:
	addq	$1, %r9
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L5
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r14
	addq	$48, %r14
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movdqu	-48(%r14,%rcx,4), %xmm0
	movdqu	-32(%r14,%rcx,4), %xmm1
	movdqu	-48(%rbx,%rcx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-32(%rbx,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	-16(%rbx,%rcx,4), %xmm1
	movdqu	(%rbx,%rcx,4), %xmm3
	movdqu	%xmm2, -48(%rbx,%rcx,4)
	movdqu	%xmm0, -32(%rbx,%rcx,4)
	movdqu	-16(%r14,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	(%r14,%rcx,4), %xmm1
	paddd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%rbx,%rcx,4)
	movdqu	%xmm1, (%rbx,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r11
	jne	 .L6
	testb	$1, %r10b
	je	 .L7
.L9:
	addq	%rax, %rcx
	movdqu	(%rsi,%rcx,4), %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm1
	movdqu	(%rdi,%rcx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
.L7:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	subl	%r8d, %edx
.L3:
	shlq	$2, %rax
	addl	$1, %edx
	nopw	(%rax,%rax)
.L8:
	movl	(%rsi,%rax), %ecx
	addl	%ecx, (%rdi,%rax)
	addq	$4, %rax
	addl	$-1, %edx
	cmpl	$1, %edx
	ja	 .L8
.L0:
	popq	%rbx
	popq	%r14
	retq
.L5:
	xorl	%ecx, %ecx
	testb	$1, %r10b
	jne	 .L9
	jmp	 .L7