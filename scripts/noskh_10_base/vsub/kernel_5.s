vsub:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testq	%rcx, %rcx
	je	 .L0
	cmpq	$8, %rcx
	jb	 .L1
	movq	%rcx, %r8
	xorl	%eax, %eax
	andq	$-8, %r8
	je	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L3:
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
	jb	 .L3
.L2:
	cmpq	%rcx, %rax
	jb	 .L4
	jmp	 .L0
.L1:
	xorl	%eax, %eax
	cmpq	%rcx, %rax
	jae	 .L0
.L4:
	movq	%rcx, %r8
	subq	%rax, %r8
	cmpq	$8, %r8
	jae	 .L5
.L9:
	movl	%ecx, %r9d
	subl	%eax, %r9d
	movq	%rax, %r8
	notq	%r8
	addq	%rcx, %r8
	andq	$3, %r9
	je	 .L6
	nopl	(%rax)
.L7:
	movl	(%rdi,%rax,4), %ebx
	subl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdx,%rax,4)
	addq	$1, %rax
	addq	$-1, %r9
	jne	 .L7
.L6:
	cmpq	$3, %r8
	jb	 .L0
	nopl	(%rax)
.L8:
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
	addq	$4, %rax
	cmpq	%rax, %rcx
	jne	 .L8
	jmp	 .L0
.L5:
	leaq	(%rdx,%rax,4), %rbx
	leaq	(%rdx,%rcx,4), %r9
	leaq	(%rdi,%rax,4), %r10
	leaq	(%rdi,%rcx,4), %r11
	leaq	(%rsi,%rax,4), %r14
	leaq	(%rsi,%rcx,4), %r15
	cmpq	%r11, %rbx
	setb	%r11b
	cmpq	%r9, %r10
	setb	%r10b
	cmpq	%r15, %rbx
	setb	%bl
	cmpq	%r9, %r14
	setb	%r9b
	testb	%r10b, %r11b
	jne	 .L9
	andb	%r9b, %bl
	jne	 .L9
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rbx
	movq	%rbx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rbx, %rbx
	je	 .L10
	movq	%r11, %rbx
	andq	$-2, %rbx
	leaq	(%rdx,%rax,4), %r14
	addq	$48, %r14
	leaq	(%rsi,%rax,4), %r15
	addq	$48, %r15
	leaq	(%rdi,%rax,4), %r12
	addq	$48, %r12
	xorl	%r10d, %r10d
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L11:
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
	jne	 .L11
	testb	$1, %r11b
	je	 .L12
.L14:
	addq	%rax, %r10
	movdqu	(%rdi,%r10,4), %xmm0
	movdqu	16(%rdi,%r10,4), %xmm1
	movdqu	(%rsi,%r10,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%r10,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%r10,4)
	movdqu	%xmm1, 16(%rdx,%r10,4)
.L12:
	cmpq	%r9, %r8
	jne	 .L13
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.L13:
	addq	%r9, %rax
	jmp	 .L9
.L10:
	xorl	%r10d, %r10d
	testb	$1, %r11b
	jne	 .L14
	jmp	 .L12