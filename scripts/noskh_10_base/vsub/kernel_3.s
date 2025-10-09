vsub:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %ecx
	jb	 .L1
	movl	%ecx, %eax
	andl	$-16, %eax
	je	 .L2
	movl	%eax, %r8d
	xorl	%eax, %eax
	nopl	(%rax)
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
	movl	32(%rdi,%rax,4), %ebx
	subl	32(%rsi,%rax,4), %ebx
	movl	%ebx, 32(%rdx,%rax,4)
	movl	36(%rdi,%rax,4), %ebx
	subl	36(%rsi,%rax,4), %ebx
	movl	%ebx, 36(%rdx,%rax,4)
	movl	40(%rdi,%rax,4), %ebx
	subl	40(%rsi,%rax,4), %ebx
	movl	%ebx, 40(%rdx,%rax,4)
	movl	44(%rdi,%rax,4), %ebx
	subl	44(%rsi,%rax,4), %ebx
	movl	%ebx, 44(%rdx,%rax,4)
	movl	48(%rdi,%rax,4), %ebx
	subl	48(%rsi,%rax,4), %ebx
	movl	%ebx, 48(%rdx,%rax,4)
	movl	52(%rdi,%rax,4), %ebx
	subl	52(%rsi,%rax,4), %ebx
	movl	%ebx, 52(%rdx,%rax,4)
	movl	56(%rdi,%rax,4), %ebx
	subl	56(%rsi,%rax,4), %ebx
	movl	%ebx, 56(%rdx,%rax,4)
	movl	60(%rdi,%rax,4), %ebx
	subl	60(%rsi,%rax,4), %ebx
	movl	%ebx, 60(%rdx,%rax,4)
	addq	$16, %rax
	cmpq	%r8, %rax
	jb	 .L3
	movl	%ecx, %r8d
	andl	$8, %r8d
	je	 .L4
.L14:
	movl	%eax, %r10d
	movl	(%rdi,%r10,4), %r9d
	subl	(%rsi,%r10,4), %r9d
	leaq	(,%r10,4), %r11
	movl	%r9d, (%rdx,%r10,4)
	movq	%r11, %r9
	orq	$4, %r9
	movl	(%rdi,%r9), %ebx
	subl	(%rsi,%r9), %ebx
	movl	%ebx, (%rdx,%r9)
	movq	%r11, %r9
	orq	$8, %r9
	movl	(%rdi,%r9), %ebx
	subl	(%rsi,%r9), %ebx
	movl	%ebx, (%rdx,%r9)
	orq	$12, %r11
	movl	(%rdi,%r11), %ebx
	subl	(%rsi,%r11), %ebx
	movl	%ebx, (%rdx,%r11)
	movl	16(%rdi,%r10,4), %ebx
	subl	16(%rsi,%r10,4), %ebx
	leaq	4(%r10), %r9
	movl	%ebx, 16(%rdx,%r10,4)
	movl	%r9d, %r10d
	shlq	$2, %r10
	movq	%r10, %r9
	orq	$4, %r9
	movl	(%rdi,%r9), %ebx
	subl	(%rsi,%r9), %ebx
	movl	%ebx, (%rdx,%r9)
	movq	%r10, %r9
	orq	$8, %r9
	movl	(%rdi,%r9), %ebx
	subl	(%rsi,%r9), %ebx
	movl	%ebx, (%rdx,%r9)
	orq	$12, %r10
	movl	(%rdi,%r10), %ebx
	subl	(%rsi,%r10), %ebx
	movl	%ebx, (%rdx,%r10)
.L4:
	orl	%r8d, %eax
.L1:
	cmpl	%ecx, %eax
	jge	 .L0
	cltq
	movslq	%ecx, %r8
	movq	%r8, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jae	 .L5
.L9:
	subl	%eax, %ecx
	movq	%rax, %rbx
	notq	%rbx
	addq	%r8, %rbx
	andq	$3, %rcx
	je	 .L6
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	movl	(%rdi,%rax,4), %ebp
	subl	(%rsi,%rax,4), %ebp
	movl	%ebp, (%rdx,%rax,4)
	addq	$1, %rax
	addq	$-1, %rcx
	jne	 .L7
.L6:
	cmpq	$3, %rbx
	jb	 .L0
	nopl	(%rax)
.L8:
	movl	(%rdi,%rax,4), %ecx
	subl	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdx,%rax,4)
	movl	4(%rdi,%rax,4), %ecx
	subl	4(%rsi,%rax,4), %ecx
	movl	%ecx, 4(%rdx,%rax,4)
	movl	8(%rdi,%rax,4), %ecx
	subl	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdx,%rax,4)
	movl	12(%rdi,%rax,4), %ecx
	subl	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdx,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r8
	jne	 .L8
	jmp	 .L0
.L5:
	leaq	(%rdx,%rax,4), %rbx
	leaq	(%rdx,%r8,4), %r10
	leaq	(%rdi,%rax,4), %r11
	leaq	(%rdi,%r8,4), %r14
	leaq	(%rsi,%rax,4), %r15
	leaq	(%rsi,%r8,4), %r12
	cmpq	%r14, %rbx
	setb	%bpl
	cmpq	%r10, %r11
	setb	%r11b
	cmpq	%r12, %rbx
	setb	%bl
	cmpq	%r10, %r15
	setb	%r10b
	testb	%r11b, %bpl
	jne	 .L9
	andb	%r10b, %bl
	jne	 .L9
	movq	%r9, %r10
	andq	$-8, %r10
	leaq	-8(%r10), %rbp
	movq	%rbp, %r14
	shrq	$3, %r14
	addq	$1, %r14
	testq	%rbp, %rbp
	je	 .L10
	movq	%r14, %rbx
	andq	$-2, %rbx
	leaq	(%rdx,%rax,4), %r15
	addq	$48, %r15
	leaq	(%rsi,%rax,4), %r12
	addq	$48, %r12
	leaq	(%rdi,%rax,4), %r13
	addq	$48, %r13
	xorl	%r11d, %r11d
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L11:
	movdqu	-48(%r13,%r11,4), %xmm0
	movdqu	-32(%r13,%r11,4), %xmm1
	movdqu	-48(%r12,%r11,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	-32(%r12,%r11,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, -48(%r15,%r11,4)
	movdqu	%xmm1, -32(%r15,%r11,4)
	movdqu	-16(%r13,%r11,4), %xmm0
	movdqu	(%r13,%r11,4), %xmm1
	movdqu	-16(%r12,%r11,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	(%r12,%r11,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, -16(%r15,%r11,4)
	movdqu	%xmm1, (%r15,%r11,4)
	addq	$16, %r11
	addq	$-2, %rbx
	jne	 .L11
	testb	$1, %r14b
	je	 .L12
.L15:
	addq	%rax, %r11
	movdqu	(%rdi,%r11,4), %xmm0
	movdqu	16(%rdi,%r11,4), %xmm1
	movdqu	(%rsi,%r11,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%r11,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%r11,4)
	movdqu	%xmm1, 16(%rdx,%r11,4)
.L12:
	cmpq	%r10, %r9
	jne	 .L13
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L2:
	xorl	%eax, %eax
	movl	%ecx, %r8d
	andl	$8, %r8d
	jne	 .L14
	jmp	 .L4
.L13:
	addq	%r10, %rax
	jmp	 .L9
.L10:
	xorl	%r11d, %r11d
	testb	$1, %r14b
	jne	 .L15
	jmp	 .L12