subeq:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L2:
	movl	(%rsi,%rax,4), %ebx
	subl	%ebx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ebx
	subl	%ebx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ebx
	subl	%ebx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ebx
	subl	%ebx, 12(%rdi,%rax,4)
	movl	16(%rsi,%rax,4), %ebx
	subl	%ebx, 16(%rdi,%rax,4)
	movl	20(%rsi,%rax,4), %ebx
	subl	%ebx, 20(%rdi,%rax,4)
	movl	24(%rsi,%rax,4), %ebx
	subl	%ebx, 24(%rdi,%rax,4)
	movl	28(%rsi,%rax,4), %ebx
	subl	%ebx, 28(%rdi,%rax,4)
	addq	$8, %rax
	addq	$-8, %rcx
	cmpq	$7, %rcx
	jg	 .L2
.L1:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %ecx
	notl	%eax
	addl	%edx, %eax
	cmpl	$7, %eax
	jb	 .L3
	leaq	(%rdi,%rcx,4), %r8
	leaq	(%rax,%rcx), %r9
	leaq	(%rsi,%r9,4), %rbx
	addq	$4, %rbx
	cmpq	%rbx, %r8
	jae	 .L4
	leaq	(%rdi,%r9,4), %r8
	addq	$4, %r8
	leaq	(%rsi,%rcx,4), %rbx
	cmpq	%r8, %rbx
	jb	 .L3
.L4:
	addq	$1, %rax
	movq	%rax, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rbx
	movq	%rbx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rbx, %rbx
	je	 .L5
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	(%rdi,%rcx,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rcx,4), %r14
	addq	$48, %r14
	xorl	%r9d, %r9d
	nopw	(%rax,%rax)
.L6:
	movdqu	-48(%r14,%r9,4), %xmm0
	movdqu	-32(%r14,%r9,4), %xmm1
	movdqu	-48(%rbx,%r9,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%rbx,%r9,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%rbx,%r9,4), %xmm1
	movdqu	(%rbx,%r9,4), %xmm3
	movdqu	%xmm2, -48(%rbx,%r9,4)
	movdqu	%xmm0, -32(%rbx,%r9,4)
	movdqu	-16(%r14,%r9,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%r14,%r9,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%rbx,%r9,4)
	movdqu	%xmm3, (%rbx,%r9,4)
	addq	$16, %r9
	addq	$-2, %r11
	jne	 .L6
	testb	$1, %r10b
	je	 .L7
.L8:
	addq	%rcx, %r9
	movdqu	(%rsi,%r9,4), %xmm0
	movdqu	16(%rsi,%r9,4), %xmm1
	movdqu	(%rdi,%r9,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%r9,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%r9,4)
	movdqu	%xmm0, 16(%rdi,%r9,4)
.L7:
	cmpq	%r8, %rax
	je	 .L0
	addq	%r8, %rcx
	nopl	(%rax,%rax)
.L3:
	movl	(%rsi,%rcx,4), %eax
	subl	%eax, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpl	%edx, %ecx
	jl	 .L3
.L0:
	popq	%rbx
	popq	%r14
	retq
.L5:
	xorl	%r9d, %r9d
	testb	$1, %r10b
	jne	 .L8
	jmp	 .L7