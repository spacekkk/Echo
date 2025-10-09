subtract_of_min_reverse:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	andl	$-8, %r8d
	leal	-1(%rcx), %r11d
	testl	%r8d, %r8d
	je	 .L1
	movl	$7, %r10d
	nopl	(%rax)
.L2:
	movq	%r10, %rbx
	movl	-28(%rdi,%r10,4), %ebp
	movl	(%rsi,%r11,4), %eax
	movl	(%rdi,%r11,4), %r9d
	cmpl	%eax, %r9d
	cmovll	%r9d, %eax
	subl	%eax, %ebp
	movl	%ebp, -28(%rdx,%r10,4)
	movl	-24(%rdi,%r10,4), %eax
	movl	-4(%rsi,%r11,4), %ebp
	movl	-4(%rdi,%r11,4), %r9d
	cmpl	%ebp, %r9d
	cmovll	%r9d, %ebp
	subl	%ebp, %eax
	movl	%eax, -24(%rdx,%r10,4)
	movl	-20(%rdi,%r10,4), %eax
	movl	-8(%rsi,%r11,4), %ebp
	movl	-8(%rdi,%r11,4), %r9d
	cmpl	%ebp, %r9d
	cmovll	%r9d, %ebp
	subl	%ebp, %eax
	movl	%eax, -20(%rdx,%r10,4)
	movl	-16(%rdi,%r10,4), %eax
	movl	-12(%rsi,%r11,4), %ebp
	movl	-12(%rdi,%r11,4), %r9d
	cmpl	%ebp, %r9d
	cmovll	%r9d, %ebp
	subl	%ebp, %eax
	movl	%eax, -16(%rdx,%r10,4)
	movl	-12(%rdi,%r10,4), %eax
	movl	-16(%rsi,%r11,4), %ebp
	movl	-16(%rdi,%r11,4), %r9d
	cmpl	%ebp, %r9d
	cmovll	%r9d, %ebp
	subl	%ebp, %eax
	movl	%eax, -12(%rdx,%r10,4)
	movl	-8(%rdi,%r10,4), %eax
	movl	-20(%rsi,%r11,4), %ebp
	movl	-20(%rdi,%r11,4), %r9d
	cmpl	%ebp, %r9d
	cmovll	%r9d, %ebp
	subl	%ebp, %eax
	movl	%eax, -8(%rdx,%r10,4)
	movl	-4(%rdi,%r10,4), %eax
	movl	-24(%rsi,%r11,4), %ebp
	movl	-24(%rdi,%r11,4), %r9d
	cmpl	%ebp, %r9d
	cmovll	%r9d, %ebp
	subl	%ebp, %eax
	movl	%eax, -4(%rdx,%r10,4)
	movl	(%rdi,%r10,4), %eax
	movl	-28(%rsi,%r11,4), %ebp
	movl	-28(%rdi,%r11,4), %r9d
	cmpl	%ebp, %r9d
	cmovll	%r9d, %ebp
	subl	%ebp, %eax
	movl	%eax, (%rdx,%r10,4)
	addq	$-8, %r11
	addq	$8, %r10
	addq	$1, %rbx
	cmpq	%r8, %rbx
	jb	 .L2
	addq	$-7, %r10
	movslq	%ecx, %r8
	cmpq	%r8, %r10
	jb	 .L3
	jmp	 .L0
.L1:
	xorl	%r10d, %r10d
	movslq	%ecx, %r8
	cmpq	%r8, %r10
	jae	 .L0
.L3:
	movq	%r8, %r15
	subq	%r10, %r15
	cmpq	$8, %r15
	jb	 .L4
	leaq	(%rdx,%r10,4), %rbp
	leaq	(%rdx,%r8,4), %r12
	leaq	(%r11,%r10), %rbx
	subq	%r8, %rbx
	leaq	(%rdi,%rbx,4), %r9
	addq	$4, %r9
	leaq	4(%rdi,%r11,4), %r14
	leaq	(%rdi,%r10,4), %rax
	movq	%rax, -16(%rsp)
	leaq	(%rdi,%r8,4), %r13
	leaq	(%rsi,%rbx,4), %rbx
	addq	$4, %rbx
	movq	%rbx, -8(%rsp)
	leaq	(%rsi,%r11,4), %rax
	addq	$4, %rax
	cmpq	%r14, %rbp
	setb	-17(%rsp)
	cmpq	%r12, %r9
	setb	%r14b
	cmpq	%r13, %rbp
	setb	%bl
	cmpq	%r12, -16(%rsp)
	setb	%r13b
	cmpq	%rax, %rbp
	setb	%r9b
	cmpq	%r12, -8(%rsp)
	setb	%bpl
	testb	%r14b, -17(%rsp)
	jne	 .L4
	andb	%r13b, %bl
	jne	 .L4
	andb	%bpl, %r9b
	jne	 .L4
	movq	%r15, %rbp
	andq	$-8, %rbp
	leaq	(%r10,%rbp), %r9
	movq	%r11, %r14
	subq	%rbp, %r14
	movq	%rbp, %r12
	negq	%r12
	leaq	(%rsi,%r11,4), %r13
	addq	$-12, %r13
	leaq	(%rdi,%r11,4), %rax
	addq	$-12, %rax
	addq	$4, %r10
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movdqu	-16(%rdi,%r10,4), %xmm0
	movdqu	(%rdi,%r10,4), %xmm1
	movdqu	-16(%r13,%rbx,4), %xmm2
	movdqu	(%r13,%rbx,4), %xmm3
	movdqu	-16(%rax,%rbx,4), %xmm4
	movdqu	(%rax,%rbx,4), %xmm5
	movdqa	%xmm3, %xmm6
	pcmpgtd	%xmm5, %xmm6
	pand	%xmm6, %xmm5
	pandn	%xmm3, %xmm6
	por	%xmm5, %xmm6
	pshufd	$27, %xmm6, %xmm3
	psubd	%xmm3, %xmm0
	movdqa	%xmm2, %xmm3
	pcmpgtd	%xmm4, %xmm3
	pand	%xmm3, %xmm4
	pandn	%xmm2, %xmm3
	por	%xmm4, %xmm3
	pshufd	$27, %xmm3, %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, -16(%rdx,%r10,4)
	movdqu	%xmm1, (%rdx,%r10,4)
	addq	$-8, %rbx
	addq	$8, %r10
	cmpq	%rbx, %r12
	jne	 .L5
	cmpq	%rbp, %r15
	jne	 .L6
	jmp	 .L0
.L4:
	movq	%r10, %r9
	movq	%r11, %r14
.L6:
	subl	%r9d, %ecx
	movq	%r9, %rax
	notq	%rax
	testb	$1, %cl
	je	 .L7
	movl	(%rdi,%r9,4), %ecx
	movl	(%rsi,%r14,4), %ebx
	movl	(%rdi,%r14,4), %ebp
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	subl	%ebx, %ecx
	movl	%ecx, (%rdx,%r9,4)
	addq	$1, %r9
	addq	$-1, %r14
.L7:
	addq	%r8, %rax
	je	 .L0
	movq	%r9, %r10
	subq	%r8, %r10
	addq	$1, %r9
	leaq	(%rsi,%r14,4), %r8
	leaq	(%rdi,%r14,4), %rsi
	xorl	%ebx, %ebx
.L8:
	movl	-4(%rdi,%r9,4), %ebp
	movl	(%r8,%rbx,4), %eax
	movl	(%rsi,%rbx,4), %ecx
	cmpl	%eax, %ecx
	cmovll	%ecx, %eax
	subl	%eax, %ebp
	movl	%ebp, -4(%rdx,%r9,4)
	movl	(%rdi,%r9,4), %eax
	movl	-4(%r8,%rbx,4), %ecx
	movl	-4(%rsi,%rbx,4), %ebp
	cmpl	%ecx, %ebp
	cmovll	%ebp, %ecx
	subl	%ecx, %eax
	movl	%eax, (%rdx,%r9,4)
	addq	$-2, %rbx
	addq	$2, %r9
	cmpq	%rbx, %r10
	jne	 .L8
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq