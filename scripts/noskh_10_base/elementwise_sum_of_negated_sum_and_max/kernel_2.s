elementwise_sum_of_negated_sum_and_max:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rsp, %r8
	movl	%ecx, %r9d
	movq	%rsp, %r10
	leaq	15(,%r9,4), %rax
	andq	$-16, %rax
	subq	%rax, %r10
	movq	%r10, %rsp
	xorl	%eax, %eax
	cmpl	$4, %ecx
	jb	 .L1
	leal	-4(%rcx), %r11d
	xorl	%eax, %eax
	nop
.L2:
	movl	$1, %ebx
	subl	(%rdi,%rax,4), %ebx
	movl	%ebx, (%r10,%rax,4)
	subl	4(%rdi,%rax,4), %ebx
	movl	%ebx, 4(%r10,%rax,4)
	subl	8(%rdi,%rax,4), %ebx
	movl	%ebx, 8(%r10,%rax,4)
	subl	12(%rdi,%rax,4), %ebx
	movl	%ebx, 12(%r10,%rax,4)
	addq	$4, %rax
	cmpq	%r11, %rax
	jbe	 .L2
.L1:
	cmpl	%ecx, %eax
	jge	 .L3
	movl	%eax, %r11d
	movl	%r9d, %ebx
	subl	%eax, %ebx
	movq	%r11, %r14
	notq	%r14
	testb	$1, %bl
	je	 .L4
	testl	%eax, %eax
	je	 .L5
	movl	-4(%r10,%r11,4), %eax
	jmp	 .L6
.L5:
	movl	$1, %eax
.L6:
	subl	(%rdi,%r11,4), %eax
	movl	%eax, (%r10,%r11,4)
	addq	$1, %r11
.L4:
	addq	%r9, %r14
	jne	 .L7
.L3:
	xorl	%eax, %eax
	cmpl	$8, %ecx
	jl	 .L8
	leal	-8(%rcx), %r11d
	xorl	%eax, %eax
	nopl	(%rax)
.L9:
	movl	(%rdi,%rax,4), %r14d
	movl	(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r14d
	cmovgl	%r14d, %ebx
	addl	(%r10,%rax,4), %ebx
	movl	%ebx, (%rdx,%rax,4)
	movl	4(%rdi,%rax,4), %r14d
	movl	4(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r14d
	cmovgl	%r14d, %ebx
	addl	4(%r10,%rax,4), %ebx
	movl	%ebx, 4(%rdx,%rax,4)
	movl	8(%rdi,%rax,4), %r14d
	movl	8(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r14d
	cmovgl	%r14d, %ebx
	addl	8(%r10,%rax,4), %ebx
	movl	%ebx, 8(%rdx,%rax,4)
	movl	12(%rdi,%rax,4), %r14d
	movl	12(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r14d
	cmovgl	%r14d, %ebx
	addl	12(%r10,%rax,4), %ebx
	movl	%ebx, 12(%rdx,%rax,4)
	movl	16(%rdi,%rax,4), %r14d
	movl	16(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r14d
	cmovgl	%r14d, %ebx
	addl	16(%r10,%rax,4), %ebx
	movl	%ebx, 16(%rdx,%rax,4)
	movl	20(%rdi,%rax,4), %r14d
	movl	20(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r14d
	cmovgl	%r14d, %ebx
	addl	20(%r10,%rax,4), %ebx
	movl	%ebx, 20(%rdx,%rax,4)
	movl	24(%rdi,%rax,4), %r14d
	movl	24(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r14d
	cmovgl	%r14d, %ebx
	addl	24(%r10,%rax,4), %ebx
	movl	%ebx, 24(%rdx,%rax,4)
	movl	28(%rdi,%rax,4), %r14d
	movl	28(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r14d
	cmovgl	%r14d, %ebx
	addl	28(%r10,%rax,4), %ebx
	movl	%ebx, 28(%rdx,%rax,4)
	addq	$8, %rax
	cmpq	%r11, %rax
	jbe	 .L9
.L8:
	cmpl	%ecx, %eax
	jge	 .L10
	movl	%eax, %eax
	movq	%r9, %r11
	subq	%rax, %r11
	cmpq	$8, %r11
	jae	 .L11
.L16:
	movq	%rax, %rcx
.L18:
	movl	%r9d, %ebx
	subl	%ecx, %ebx
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %bl
	je	 .L12
	movl	(%rdi,%rcx,4), %r11d
	movl	(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %r11d
	cmovgl	%r11d, %ebx
	addl	(%r10,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	addq	$1, %rcx
.L12:
	addq	%r9, %rax
	je	 .L10
.L13:
	movl	(%rdi,%rcx,4), %eax
	movl	(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	(%r10,%rcx,4), %ebx
	movl	%ebx, (%rdx,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	4(%rsi,%rcx,4), %ebx
	cmpl	%ebx, %eax
	cmovgl	%eax, %ebx
	addl	4(%r10,%rcx,4), %ebx
	movl	%ebx, 4(%rdx,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r9
	jne	 .L13
	jmp	 .L10
nopw	%cs:(%rax,%rax)
.L14:
	movl	-4(%r10,%r11,4), %eax
.L15:
	subl	(%rdi,%r11,4), %eax
	movl	%eax, (%r10,%r11,4)
	subl	4(%rdi,%r11,4), %eax
	movl	%eax, 4(%r10,%r11,4)
	addq	$2, %r11
	cmpq	%r11, %r9
	je	 .L3
.L7:
	testq	%r11, %r11
	jne	 .L14
	movl	$1, %eax
	jmp	 .L15
.L11:
	leaq	(%rdx,%rax,4), %rcx
	leaq	(%rdx,%r9,4), %rbx
	leaq	(%rdi,%rax,4), %r14
	leaq	(%rdi,%r9,4), %r15
	leaq	(%rsi,%rax,4), %r12
	leaq	(%rsi,%r9,4), %r13
	cmpq	%r15, %rcx
	setb	%r15b
	cmpq	%rbx, %r14
	setb	%r14b
	cmpq	%r13, %rcx
	setb	%cl
	cmpq	%rbx, %r12
	setb	%bl
	testb	%r14b, %r15b
	jne	 .L16
	andb	%bl, %cl
	jne	 .L16
	movq	%r11, %r14
	andq	$-8, %r14
	leaq	(%r14,%rax), %rcx
	leaq	(%rdi,%rax,4), %r15
	addq	$16, %r15
	leaq	(%rsi,%rax,4), %r12
	addq	$16, %r12
	leaq	(%r10,%rax,4), %r13
	addq	$16, %r13
	leaq	(%rdx,%rax,4), %rax
	addq	$16, %rax
	xorl	%ebx, %ebx
.L17:
	movdqu	-16(%r15,%rbx,4), %xmm0
	movdqu	(%r15,%rbx,4), %xmm1
	movdqu	-16(%r12,%rbx,4), %xmm2
	movdqu	(%r12,%rbx,4), %xmm3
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
	movdqu	-16(%r13,%rbx,4), %xmm1
	paddd	%xmm4, %xmm1
	movdqu	(%r13,%rbx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	%xmm1, -16(%rax,%rbx,4)
	movdqu	%xmm2, (%rax,%rbx,4)
	addq	$8, %rbx
	cmpq	%rbx, %r14
	jne	 .L17
	cmpq	%r14, %r11
	jne	 .L18
.L10:
	movq	%r8, %rsp
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.L0:
	retq