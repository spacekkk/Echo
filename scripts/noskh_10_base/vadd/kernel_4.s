vadd:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$7, %ecx
	ja	 .L1
	movl	(%rsi), %eax
	addl	(%rdi), %eax
	movl	%eax, (%rdx)
	cmpl	$1, %ecx
	je	 .L0
	movl	4(%rsi), %eax
	addl	4(%rdi), %eax
	movl	%eax, 4(%rdx)
	cmpl	$2, %ecx
	je	 .L0
	movl	8(%rsi), %eax
	addl	8(%rdi), %eax
	movl	%eax, 8(%rdx)
	cmpl	$3, %ecx
	je	 .L0
	movl	12(%rsi), %eax
	addl	12(%rdi), %eax
	movl	%eax, 12(%rdx)
	cmpl	$4, %ecx
	je	 .L0
	movl	16(%rsi), %eax
	addl	16(%rdi), %eax
	movl	%eax, 16(%rdx)
	cmpl	$5, %ecx
	je	 .L0
	movl	20(%rsi), %eax
	addl	20(%rdi), %eax
	movl	%eax, 20(%rdx)
	cmpl	$6, %ecx
	je	 .L0
	movl	24(%rsi), %eax
	addl	24(%rdi), %eax
	movl	%eax, 24(%rdx)
	jmp	 .L0
.L1:
	movl	%ecx, %eax
	andl	$-8, %eax
	je	 .L2
	movl	%eax, %r8d
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L3:
	movl	(%rsi,%rax,4), %ebx
	addl	(%rdi,%rax,4), %ebx
	movl	%ebx, (%rdx,%rax,4)
	movl	4(%rsi,%rax,4), %ebx
	addl	4(%rdi,%rax,4), %ebx
	movl	%ebx, 4(%rdx,%rax,4)
	movl	8(%rsi,%rax,4), %ebx
	addl	8(%rdi,%rax,4), %ebx
	movl	%ebx, 8(%rdx,%rax,4)
	movl	12(%rsi,%rax,4), %ebx
	addl	12(%rdi,%rax,4), %ebx
	movl	%ebx, 12(%rdx,%rax,4)
	movl	16(%rsi,%rax,4), %ebx
	addl	16(%rdi,%rax,4), %ebx
	movl	%ebx, 16(%rdx,%rax,4)
	movl	20(%rsi,%rax,4), %ebx
	addl	20(%rdi,%rax,4), %ebx
	movl	%ebx, 20(%rdx,%rax,4)
	movl	24(%rsi,%rax,4), %ebx
	addl	24(%rdi,%rax,4), %ebx
	movl	%ebx, 24(%rdx,%rax,4)
	movl	28(%rsi,%rax,4), %ebx
	addl	28(%rdi,%rax,4), %ebx
	movl	%ebx, 28(%rdx,%rax,4)
	addq	$8, %rax
	cmpq	%r8, %rax
	jb	 .L3
	cmpl	%ecx, %eax
	jl	 .L4
	jmp	 .L0
.L2:
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	jge	 .L0
.L4:
	movl	%eax, %eax
	movl	%ecx, %r10d
	movq	%r10, %r8
	subq	%rax, %r8
	cmpq	$8, %r8
	jae	 .L5
.L9:
	movl	%r10d, %ebx
	subl	%eax, %ebx
	movq	%rax, %r8
	notq	%r8
	addq	%r10, %r8
	andq	$3, %rbx
	je	 .L6
	nop
.L7:
	movl	(%rsi,%rax,4), %ecx
	addl	(%rdi,%rax,4), %ecx
	movl	%ecx, (%rdx,%rax,4)
	addq	$1, %rax
	addq	$-1, %rbx
	jne	 .L7
.L6:
	cmpq	$3, %r8
	jb	 .L0
	nopl	(%rax)
.L8:
	movl	(%rsi,%rax,4), %ecx
	addl	(%rdi,%rax,4), %ecx
	movl	%ecx, (%rdx,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	addl	4(%rdi,%rax,4), %ecx
	movl	%ecx, 4(%rdx,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	addl	8(%rdi,%rax,4), %ecx
	movl	%ecx, 8(%rdx,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	addl	12(%rdi,%rax,4), %ecx
	movl	%ecx, 12(%rdx,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r10
	jne	 .L8
	jmp	 .L0
.L5:
	leaq	(%rdx,%rax,4), %rcx
	leaq	(%rdx,%r10,4), %rbx
	leaq	(%rdi,%rax,4), %r9
	leaq	(%rdi,%r10,4), %r11
	leaq	(%rsi,%rax,4), %r14
	leaq	(%rsi,%r10,4), %r15
	cmpq	%r11, %rcx
	setb	%r11b
	cmpq	%rbx, %r9
	setb	%r9b
	cmpq	%r15, %rcx
	setb	%cl
	cmpq	%rbx, %r14
	setb	%bl
	testb	%r9b, %r11b
	jne	 .L9
	andb	%bl, %cl
	jne	 .L9
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rcx
	movq	%rcx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rcx, %rcx
	je	 .L10
	movq	%r11, %rbx
	andq	$-2, %rbx
	leaq	(%rdx,%rax,4), %r14
	addq	$48, %r14
	leaq	(%rsi,%rax,4), %r15
	addq	$48, %r15
	leaq	(%rdi,%rax,4), %r12
	addq	$48, %r12
	xorl	%ecx, %ecx
	nop
.L11:
	movdqu	-48(%r12,%rcx,4), %xmm0
	movdqu	-32(%r12,%rcx,4), %xmm1
	movdqu	-48(%r15,%rcx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-32(%r15,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, -48(%r14,%rcx,4)
	movdqu	%xmm0, -32(%r14,%rcx,4)
	movdqu	-16(%r12,%rcx,4), %xmm0
	movdqu	(%r12,%rcx,4), %xmm1
	movdqu	-16(%r15,%rcx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	(%r15,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, -16(%r14,%rcx,4)
	movdqu	%xmm0, (%r14,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rbx
	jne	 .L11
	jmp	 .L12
.L10:
	xorl	%ecx, %ecx
.L12:
	testb	$1, %r11b
	je	 .L13
	addq	%rax, %rcx
	movdqu	(%rdi,%rcx,4), %xmm0
	movdqu	16(%rdi,%rcx,4), %xmm1
	movdqu	(%rsi,%rcx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rsi,%rcx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdx,%rcx,4)
	movdqu	%xmm0, 16(%rdx,%rcx,4)
.L13:
	cmpq	%r9, %r8
	jne	 .L14
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.L14:
	addq	%r9, %rax
	jmp	 .L9