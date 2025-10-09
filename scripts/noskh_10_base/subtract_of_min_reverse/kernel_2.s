subtract_of_min_reverse:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testq	%rcx, %rcx
	je	 .L0
	cmpq	$8, %rcx
	jb	 .L1
	movq	%rcx, %r8
	andq	$-8, %r8
	je	 .L2
	xorl	%r10d, %r10d
	movabsq	$4611686018427387900, %r11
	movabsq	$4611686018427387899, %r14
	movabsq	$4611686018427387898, %r15
	movabsq	$4611686018427387897, %r12
	movabsq	$4611686018427387896, %r13
	movq	%rcx, %rbx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movl	-4(%rdi,%rbx,4), %ebp
	movl	-4(%rsi,%rbx,4), %r9d
	cmpl	%r9d, %ebp
	cmovll	%ebp, %r9d
	movl	(%rdi,%r10,4), %ebp
	subl	%r9d, %ebp
	movl	%ebp, (%rdx,%r10,4)
	movq	%r10, %rax
	movabsq	$4611686018427387902, %rbp
	xorq	%rbp, %rax
	addq	%rcx, %rax
	movl	(%rdi,%rax,4), %ebp
	movl	(%rsi,%rax,4), %eax
	cmpl	%eax, %ebp
	cmovll	%ebp, %eax
	movl	4(%rdi,%r10,4), %ebp
	subl	%eax, %ebp
	movl	%ebp, 4(%rdx,%r10,4)
	movq	%r10, %rax
	movabsq	$4611686018427387901, %rbp
	xorq	%rbp, %rax
	addq	%rcx, %rax
	movl	(%rdi,%rax,4), %ebp
	movl	(%rsi,%rax,4), %eax
	cmpl	%eax, %ebp
	cmovll	%ebp, %eax
	movl	8(%rdi,%r10,4), %ebp
	subl	%eax, %ebp
	movl	%ebp, 8(%rdx,%r10,4)
	movq	%r10, %rax
	xorq	%r11, %rax
	addq	%rcx, %rax
	movl	(%rdi,%rax,4), %ebp
	movl	(%rsi,%rax,4), %eax
	cmpl	%eax, %ebp
	cmovll	%ebp, %eax
	movl	12(%rdi,%r10,4), %ebp
	subl	%eax, %ebp
	movl	%ebp, 12(%rdx,%r10,4)
	movq	%r10, %rax
	xorq	%r14, %rax
	addq	%rcx, %rax
	movl	(%rdi,%rax,4), %ebp
	movl	(%rsi,%rax,4), %eax
	cmpl	%eax, %ebp
	cmovll	%ebp, %eax
	movl	16(%rdi,%r10,4), %ebp
	subl	%eax, %ebp
	movl	%ebp, 16(%rdx,%r10,4)
	movq	%r10, %rax
	xorq	%r15, %rax
	addq	%rcx, %rax
	movl	(%rdi,%rax,4), %ebp
	movl	(%rsi,%rax,4), %eax
	cmpl	%eax, %ebp
	cmovll	%ebp, %eax
	movl	20(%rdi,%r10,4), %ebp
	subl	%eax, %ebp
	movl	%ebp, 20(%rdx,%r10,4)
	movq	%r10, %rax
	xorq	%r12, %rax
	addq	%rcx, %rax
	movl	(%rdi,%rax,4), %ebp
	movl	(%rsi,%rax,4), %eax
	cmpl	%eax, %ebp
	cmovll	%ebp, %eax
	movl	24(%rdi,%r10,4), %ebp
	subl	%eax, %ebp
	movl	%ebp, 24(%rdx,%r10,4)
	movq	%r10, %rax
	xorq	%r13, %rax
	addq	%rcx, %rax
	movl	(%rdi,%rax,4), %ebp
	movl	(%rsi,%rax,4), %eax
	cmpl	%eax, %ebp
	cmovll	%ebp, %eax
	movl	28(%rdi,%r10,4), %ebp
	subl	%eax, %ebp
	movl	%ebp, 28(%rdx,%r10,4)
	addq	$8, %r10
	addq	$-8, %rbx
	cmpq	%r8, %r10
	jb	 .L3
	cmpq	%rcx, %r8
	jae	 .L0
	jmp	 .L4
.L1:
	xorl	%r8d, %r8d
	cmpq	%rcx, %r8
	jae	 .L0
	jmp	 .L4
.L2:
	xorl	%r8d, %r8d
	cmpq	%rcx, %r8
	jae	 .L0
.L4:
	movq	%rcx, %r10
	subq	%r8, %r10
	cmpq	$8, %r10
	jb	 .L5
	leaq	(%rdx,%r8,4), %rbp
	leaq	(%rdx,%rcx,4), %rbx
	leaq	(%rdi,%r8,4), %r9
	leaq	(%rdi,%rcx,4), %rax
	leaq	(%rdi,%r10,4), %r11
	leaq	(%rsi,%r10,4), %r14
	cmpq	%rax, %rbp
	setb	%r15b
	cmpq	%rbx, %r9
	setb	%r12b
	cmpq	%r11, %rbp
	setb	%al
	cmpq	%rdi, %rbx
	seta	%r9b
	cmpq	%r14, %rbp
	setb	%bpl
	cmpq	%rsi, %rbx
	seta	%r11b
	testb	%r12b, %r15b
	jne	 .L5
	andb	%r9b, %al
	jne	 .L5
	andb	%r11b, %bpl
	jne	 .L5
	movq	%r10, %r9
	andq	$-8, %r9
	leaq	(%r8,%r9), %rax
	movq	%r9, %r11
	negq	%r11
	leaq	(%rsi,%r10,4), %r14
	addq	$-16, %r14
	leaq	(%rdi,%r10,4), %r15
	addq	$-16, %r15
	addq	$4, %r8
	xorl	%ebx, %ebx
	nopl	(%rax,%rax)
.L6:
	movdqu	-16(%r15,%rbx,4), %xmm0
	movdqu	(%r15,%rbx,4), %xmm1
	movdqu	-16(%r14,%rbx,4), %xmm2
	movdqu	(%r14,%rbx,4), %xmm3
	movdqa	%xmm3, %xmm4
	pcmpgtd	%xmm1, %xmm4
	pand	%xmm4, %xmm1
	pandn	%xmm3, %xmm4
	por	%xmm1, %xmm4
	pshufd	$27, %xmm4, %xmm1
	movdqa	%xmm2, %xmm3
	pcmpgtd	%xmm0, %xmm3
	pand	%xmm3, %xmm0
	pandn	%xmm2, %xmm3
	por	%xmm0, %xmm3
	pshufd	$27, %xmm3, %xmm0
	movdqu	-16(%rdi,%r8,4), %xmm2
	psubd	%xmm1, %xmm2
	movdqu	(%rdi,%r8,4), %xmm1
	psubd	%xmm0, %xmm1
	movdqu	%xmm2, -16(%rdx,%r8,4)
	movdqu	%xmm1, (%rdx,%r8,4)
	addq	$-8, %rbx
	addq	$8, %r8
	cmpq	%rbx, %r11
	jne	 .L6
	cmpq	%r9, %r10
	jne	 .L7
	jmp	 .L0
.L5:
	movq	%r8, %rax
.L7:
	movl	%ecx, %ebp
	subl	%eax, %ebp
	movq	%rax, %rbx
	notq	%rbx
	testb	$1, %bpl
	je	 .L8
	leaq	(%rbx,%rcx), %rbp
	movl	(%rdi,%rbp,4), %r8d
	movl	(%rsi,%rbp,4), %r9d
	cmpl	%r9d, %r8d
	cmovll	%r8d, %r9d
	movl	(%rdi,%rax,4), %ebp
	subl	%r9d, %ebp
	movl	%ebp, (%rdx,%rax,4)
	addq	$1, %rax
.L8:
	addq	%rcx, %rbx
	je	 .L0
	subq	%rax, %rcx
	addq	$1, %rax
nopw	%cs:(%rax,%rax)
	nop
.L9:
	movl	-4(%rdi,%rcx,4), %ebp
	movl	-4(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	-4(%rdi,%rax,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, -4(%rdx,%rax,4)
	movl	-8(%rdi,%rcx,4), %ebp
	movl	-8(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	(%rdi,%rax,4), %ebp
	subl	%ebx, %ebp
	movl	%ebp, (%rdx,%rax,4)
	addq	$2, %rax
	addq	$-2, %rcx
	jne	 .L9
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq