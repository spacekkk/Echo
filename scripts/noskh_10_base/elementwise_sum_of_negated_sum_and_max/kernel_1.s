elementwise_sum_of_negated_sum_and_max:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	xorl	%ebp, %ebp
	movl	%r8d, %r9d
	cmpl	$8, %r8d
	jl	 .L0
	xorl	%ebp, %ebp
	nopw	(%rax,%rax)
.L1:
	movq	%rbp, %rax
	movl	$1, %ebx
	subl	(%rsi,%rbp,4), %ebx
	movl	%ebx, (%rcx,%rbp,4)
	subl	4(%rsi,%rbp,4), %ebx
	movl	%ebx, 4(%rcx,%rbp,4)
	subl	8(%rsi,%rbp,4), %ebx
	movl	%ebx, 8(%rcx,%rbp,4)
	subl	12(%rsi,%rbp,4), %ebx
	movl	%ebx, 12(%rcx,%rbp,4)
	subl	16(%rsi,%rbp,4), %ebx
	movl	%ebx, 16(%rcx,%rbp,4)
	subl	20(%rsi,%rbp,4), %ebx
	movl	%ebx, 20(%rcx,%rbp,4)
	subl	24(%rsi,%rbp,4), %ebx
	movl	%ebx, 24(%rcx,%rbp,4)
	subl	28(%rsi,%rbp,4), %ebx
	addq	$8, %rbp
	movl	%ebx, 28(%rcx,%rax,4)
	addq	$16, %rax
	cmpq	%r9, %rax
	jbe	 .L1
.L0:
	cmpl	%r8d, %ebp
	jge	 .L2
	movl	%ebp, %ebp
	movq	%r9, %r10
	subq	%rbp, %r10
	cmpq	$8, %r10
	jb	 .L3
	leaq	(%rcx,%rbp,4), %r11
	leaq	(%rsi,%r9,4), %rbx
	cmpq	%rbx, %r11
	jae	 .L4
	leaq	(%rcx,%r9,4), %r11
	leaq	(%rsi,%rbp,4), %rbx
	cmpq	%r11, %rbx
	jb	 .L3
.L4:
	movq	%r10, %r11
	andq	$-8, %r11
	leaq	-8(%r11), %rbx
	movq	%rbx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	testq	%rbx, %rbx
	je	 .L5
	movq	%r14, %r15
	andq	$-2, %r15
	leaq	(%rcx,%rbp,4), %r12
	addq	$48, %r12
	leaq	(%rsi,%rbp,4), %r13
	addq	$48, %r13
	xorl	%ebx, %ebx
	movdqa	, %xmm0 <elementwise_sum_of_negated_sum_and_max+0xec>
	nopl	(%rax)
.L6:
	movdqu	-48(%r13,%rbx,4), %xmm1
	movdqu	-32(%r13,%rbx,4), %xmm2
	movdqa	%xmm0, %xmm3
	psubd	%xmm1, %xmm3
	movdqa	%xmm0, %xmm1
	psubd	%xmm2, %xmm1
	movdqu	%xmm3, -48(%r12,%rbx,4)
	movdqu	%xmm1, -32(%r12,%rbx,4)
	movdqu	-16(%r13,%rbx,4), %xmm1
	movdqu	(%r13,%rbx,4), %xmm2
	movdqa	%xmm0, %xmm3
	psubd	%xmm1, %xmm3
	movdqa	%xmm0, %xmm1
	psubd	%xmm2, %xmm1
	movdqu	%xmm3, -16(%r12,%rbx,4)
	movdqu	%xmm1, (%r12,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %r15
	jne	 .L6
	testb	$1, %r14b
	je	 .L7
.L17:
	addq	%rbp, %rbx
	movdqu	(%rsi,%rbx,4), %xmm0
	movdqu	16(%rsi,%rbx,4), %xmm1
	movdqa	, %xmm2 <elementwise_sum_of_negated_sum_and_max+0x16d>
	movdqa	%xmm2, %xmm3
	psubd	%xmm0, %xmm3
	psubd	%xmm1, %xmm2
	movdqu	%xmm3, (%rcx,%rbx,4)
	movdqu	%xmm2, 16(%rcx,%rbx,4)
.L7:
	cmpq	%r11, %r10
	je	 .L2
	addq	%r11, %rbp
.L3:
	movl	%r9d, %ebx
	subl	%ebp, %ebx
	movq	%rbp, %r10
	notq	%r10
	addq	%r9, %r10
	andq	$3, %rbx
	je	 .L8
.L9:
	movl	$1, %eax
	subl	(%rsi,%rbp,4), %eax
	movl	%eax, (%rcx,%rbp,4)
	addq	$1, %rbp
	addq	$-1, %rbx
	jne	 .L9
.L8:
	cmpq	$3, %r10
	jb	 .L2
	nopl	(%rax,%rax)
.L10:
	movl	$1, %eax
	subl	(%rsi,%rbp,4), %eax
	movl	%eax, (%rcx,%rbp,4)
	movl	$1, %eax
	subl	4(%rsi,%rbp,4), %eax
	movl	%eax, 4(%rcx,%rbp,4)
	movl	$1, %eax
	subl	8(%rsi,%rbp,4), %eax
	movl	%eax, 8(%rcx,%rbp,4)
	movl	$1, %eax
	subl	12(%rsi,%rbp,4), %eax
	movl	%eax, 12(%rcx,%rbp,4)
	addq	$4, %rbp
	cmpq	%rbp, %r9
	jne	 .L10
.L2:
	testl	%r8d, %r8d
	jle	 .L11
	cmpl	$8, %r8d
	jae	 .L12
	xorl	%eax, %eax
	jmp	 .L13
.L12:
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	seta	%r15b
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	seta	%r14b
	leaq	(%rdx,%r9,4), %rbx
	cmpq	%rdi, %rbx
	seta	%bl
	leaq	(%rcx,%r9,4), %rbp
	cmpq	%rdx, %rax
	seta	%r10b
	cmpq	%rdi, %rbp
	seta	%r8b
	cmpq	%rcx, %rax
	seta	%r11b
	xorl	%eax, %eax
	testb	%r14b, %r15b
	jne	 .L13
	andb	%r10b, %bl
	jne	 .L13
	andb	%r11b, %r8b
	jne	 .L13
	movl	%r9d, %eax
	andl	$-8, %eax
	leaq	(,%r9,4), %r8
	andq	$-32, %r8
	xorl	%ebx, %ebx
	nopl	(%rax,%rax)
.L14:
	movdqu	(%rsi,%rbx), %xmm0
	movdqu	16(%rsi,%rbx), %xmm1
	movdqu	(%rdx,%rbx), %xmm2
	movdqu	16(%rdx,%rbx), %xmm3
	movdqa	%xmm0, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm0
	pandn	%xmm2, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm1, %xmm0
	pcmpgtd	%xmm3, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movdqu	(%rcx,%rbx), %xmm1
	paddd	%xmm4, %xmm1
	movdqu	16(%rcx,%rbx), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rbx)
	movdqu	%xmm2, 16(%rdi,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r8
	jne	 .L14
	cmpq	%r9, %rax
	je	 .L11
.L13:
	movq	%rax, %rbx
	notq	%rbx
	testb	$1, %r9b
	je	 .L15
	movl	(%rsi,%rax,4), %r8d
	movl	(%rdx,%rax,4), %ebp
	cmpl	%ebp, %r8d
	cmovgl	%r8d, %ebp
	addl	(%rcx,%rax,4), %ebp
	movl	%ebp, (%rdi,%rax,4)
	orq	$1, %rax
.L15:
	addq	%r9, %rbx
	je	 .L11
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L16:
	movl	(%rsi,%rax,4), %ebp
	movl	(%rdx,%rax,4), %ebx
	cmpl	%ebx, %ebp
	cmovgl	%ebp, %ebx
	addl	(%rcx,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ebp
	movl	4(%rdx,%rax,4), %ebx
	cmpl	%ebx, %ebp
	cmovgl	%ebp, %ebx
	addl	4(%rcx,%rax,4), %ebx
	movl	%ebx, 4(%rdi,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %r9
	jne	 .L16
.L11:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L5:
	xorl	%ebx, %ebx
	testb	$1, %r14b
	jne	 .L17
	jmp	 .L7