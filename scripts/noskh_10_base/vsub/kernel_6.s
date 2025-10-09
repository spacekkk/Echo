vsub:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %ecx
	jb	 .L1
	movl	%ecx, %ebx
	andl	$-8, %ebx
	je	 .L1
	movl	%ebx, %r8d
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movl	(%rdi,%rax,4), %ebx
	subl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdx,%rax,4)
	movl	4(%rdi,%rax,4), %ebx
	subl	4(%rsi,%rax,4), %ebx
	movl	%ebx, 4(%rdx,%rax,4)
	movl	8(%rdi,%rax,4), %ebx
	subl	8(%rsi,%rax,4), %ebx
	movl	%ebx, 8(%rdx,%rax,4)
	movl	12(%rdi,%rax,4), %ebx
	subl	12(%rsi,%rax,4), %ebx
	movl	%ebx, 12(%rdx,%rax,4)
	movl	16(%rdi,%rax,4), %ebx
	subl	16(%rsi,%rax,4), %ebx
	movl	%ebx, 16(%rdx,%rax,4)
	movl	20(%rdi,%rax,4), %ebx
	subl	20(%rsi,%rax,4), %ebx
	movl	%ebx, 20(%rdx,%rax,4)
	movl	24(%rdi,%rax,4), %ebx
	subl	24(%rsi,%rax,4), %ebx
	movl	%ebx, 24(%rdx,%rax,4)
	movl	28(%rdi,%rax,4), %ebx
	subl	28(%rsi,%rax,4), %ebx
	movl	%ebx, 28(%rdx,%rax,4)
	addq	$8, %rax
	cmpq	%r8, %rax
	jb	 .L2
.L1:
	cmpl	%ecx, %eax
	jge	 .L0
	movl	%eax, %r8d
	notl	%eax
	addl	%ecx, %eax
	cmpl	$7, %eax
	jae	 .L3
nopw	%cs:(%rax,%rax)
.L4:
	movl	(%rdi,%r8,4), %eax
	subl	(%rsi,%r8,4), %eax
	movl	%eax, (%rdx,%r8,4)
	addq	$1, %r8
	cmpl	%ecx, %r8d
	jl	 .L4
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L3:
	leaq	(%rdx,%r8,4), %r9
	leaq	(%rax,%r8), %rbx
	leaq	(%rdx,%rbx,4), %r10
	addq	$4, %r10
	leaq	(%rdi,%r8,4), %r11
	leaq	(%rdi,%rbx,4), %r14
	addq	$4, %r14
	leaq	(%rsi,%r8,4), %r15
	leaq	(%rsi,%rbx,4), %rbx
	addq	$4, %rbx
	cmpq	%r14, %r9
	setb	%bpl
	cmpq	%r10, %r11
	setb	%r11b
	cmpq	%rbx, %r9
	setb	%bl
	cmpq	%r10, %r15
	setb	%r9b
	testb	%r11b, %bpl
	jne	 .L4
	andb	%r9b, %bl
	jne	 .L4
	addq	$1, %rax
	movq	%rax, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rbp
	movq	%rbp, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rbp, %rbp
	je	 .L5
	movq	%r11, %rbx
	andq	$-2, %rbx
	leaq	(%rdx,%r8,4), %r14
	addq	$48, %r14
	leaq	(%rsi,%r8,4), %r15
	addq	$48, %r15
	leaq	(%rdi,%r8,4), %r12
	addq	$48, %r12
	xorl	%r10d, %r10d
.L6:
	movdqu	-48(%r12,%r10,4), %xmm0
	movdqu	-32(%r12,%r10,4), %xmm1
	movdqu	-48(%r15,%r10,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	-32(%r15,%r10,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, -48(%r14,%r10,4)
	movdqu	%xmm1, -32(%r14,%r10,4)
	movdqu	-16(%r12,%r10,4), %xmm0
	movdqu	(%r12,%r10,4), %xmm1
	movdqu	-16(%r15,%r10,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	(%r15,%r10,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, -16(%r14,%r10,4)
	movdqu	%xmm1, (%r14,%r10,4)
	addq	$16, %r10
	addq	$-2, %rbx
	jne	 .L6
	testb	$1, %r11b
	je	 .L7
.L8:
	addq	%r8, %r10
	movdqu	(%rdi,%r10,4), %xmm0
	movdqu	16(%rdi,%r10,4), %xmm1
	movdqu	(%rsi,%r10,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%r10,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%r10,4)
	movdqu	%xmm1, 16(%rdx,%r10,4)
.L7:
	cmpq	%r9, %rax
	je	 .L0
	addq	%r9, %r8
	jmp	 .L4
.L5:
	xorl	%r10d, %r10d
	testb	$1, %r11b
	jne	 .L8
	jmp	 .L7