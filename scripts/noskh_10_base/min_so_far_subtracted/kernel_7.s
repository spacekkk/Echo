min_so_far_subtracted:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movl	%ecx, %r9d
	andl	$-8, %r9d
	xorl	%eax, %eax
	cmpl	$8, %ecx
	cmovll	%eax, %r9d
	movl	%r9d, %r10d
	testl	%r9d, %r9d
	jle	 .L0
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L1:
	movl	(%rdi,%rax,4), %ebp
	movl	(%rsi,%rax,4), %ebx
	movl	4(%rsi,%rax,4), %r8d
	cmpl	%ebp, %ebx
	cmovll	%ebx, %ebp
	movl	%ebp, (%rsi,%rax,4)
	movl	4(%rdi,%rax,4), %ebp
	cmpl	%ebp, %r8d
	cmovll	%r8d, %ebp
	movl	%ebp, 4(%rsi,%rax,4)
	movl	8(%rsi,%rax,4), %ebp
	movl	8(%rdi,%rax,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	%ebx, 8(%rsi,%rax,4)
	movl	12(%rsi,%rax,4), %ebp
	movl	12(%rdi,%rax,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	%ebx, 12(%rsi,%rax,4)
	movl	16(%rsi,%rax,4), %ebp
	movl	16(%rdi,%rax,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	%ebx, 16(%rsi,%rax,4)
	movl	20(%rsi,%rax,4), %ebp
	movl	20(%rdi,%rax,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	%ebx, 20(%rsi,%rax,4)
	movl	24(%rsi,%rax,4), %ebp
	movl	24(%rdi,%rax,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	%ebx, 24(%rsi,%rax,4)
	movl	28(%rsi,%rax,4), %ebp
	movl	28(%rdi,%rax,4), %ebx
	cmpl	%ebx, %ebp
	cmovll	%ebp, %ebx
	movl	%ebx, 28(%rsi,%rax,4)
	addq	$8, %rax
	cmpq	%r10, %rax
	jb	 .L1
.L0:
	movl	%ecx, %r8d
	cmpl	%ecx, %eax
	jge	 .L2
	movl	%eax, %r14d
	movq	%r8, %r11
	subq	%r14, %r11
	cmpq	$8, %r11
	jb	 .L3
	leaq	(%rsi,%r14,4), %rbx
	leaq	(%rdi,%r8,4), %rbp
	cmpq	%rbp, %rbx
	jae	 .L4
	leaq	(%rsi,%r8,4), %rbx
	leaq	(%rdi,%r14,4), %rbp
	cmpq	%rbx, %rbp
	jb	 .L3
.L4:
	movq	%r11, %rax
	andq	$-8, %rax
	leaq	-8(%rax), %rbx
	movq	%rbx, %r15
	shrq	$3, %r15
	addq	$1, %r15
	testq	%rbx, %rbx
	je	 .L5
	movq	%r15, %r12
	andq	$-2, %r12
	leaq	(%rdi,%r14,4), %r13
	addq	$48, %r13
	leaq	(%rsi,%r14,4), %rbp
	addq	$48, %rbp
	xorl	%ebx, %ebx
	nopl	(%rax)
.L6:
	movdqu	-48(%r13,%rbx,4), %xmm1
	movdqu	-32(%r13,%rbx,4), %xmm2
	movdqu	-48(%rbp,%rbx,4), %xmm3
	movdqu	-32(%rbp,%rbx,4), %xmm4
	movdqu	-16(%rbp,%rbx,4), %xmm5
	movdqu	(%rbp,%rbx,4), %xmm0
	movdqa	%xmm1, %xmm6
	pcmpgtd	%xmm3, %xmm6
	pand	%xmm6, %xmm3
	pandn	%xmm1, %xmm6
	por	%xmm3, %xmm6
	movdqa	%xmm2, %xmm1
	pcmpgtd	%xmm4, %xmm1
	pand	%xmm1, %xmm4
	pandn	%xmm2, %xmm1
	por	%xmm4, %xmm1
	movdqu	%xmm6, -48(%rbp,%rbx,4)
	movdqu	%xmm1, -32(%rbp,%rbx,4)
	movdqu	-16(%r13,%rbx,4), %xmm1
	movdqu	(%r13,%rbx,4), %xmm2
	movdqa	%xmm1, %xmm3
	pcmpgtd	%xmm5, %xmm3
	pand	%xmm3, %xmm5
	pandn	%xmm1, %xmm3
	por	%xmm5, %xmm3
	movdqa	%xmm2, %xmm1
	pcmpgtd	%xmm0, %xmm1
	pand	%xmm1, %xmm0
	pandn	%xmm2, %xmm1
	por	%xmm0, %xmm1
	movdqu	%xmm3, -16(%rbp,%rbx,4)
	movdqu	%xmm1, (%rbp,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %r12
	jne	 .L6
	testb	$1, %r15b
	je	 .L7
.L22:
	addq	%r14, %rbx
	movdqu	(%rsi,%rbx,4), %xmm0
	movdqu	16(%rsi,%rbx,4), %xmm1
	movdqu	(%rdi,%rbx,4), %xmm2
	movdqu	16(%rdi,%rbx,4), %xmm3
	movdqa	%xmm2, %xmm4
	pcmpgtd	%xmm0, %xmm4
	pand	%xmm4, %xmm0
	pandn	%xmm2, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm3, %xmm0
	pcmpgtd	%xmm1, %xmm0
	pand	%xmm0, %xmm1
	pandn	%xmm3, %xmm0
	por	%xmm1, %xmm0
	movdqu	%xmm4, (%rsi,%rbx,4)
	movdqu	%xmm0, 16(%rsi,%rbx,4)
.L7:
	cmpq	%rax, %r11
	je	 .L2
	addq	%rax, %r14
.L3:
	movl	%r8d, %ebx
	subl	%r14d, %ebx
	movq	%r14, %rbp
	notq	%rbp
	testb	$1, %bl
	je	 .L8
	movl	(%rsi,%r14,4), %r11d
	movl	(%rdi,%r14,4), %ebx
	cmpl	%ebx, %r11d
	cmovll	%r11d, %ebx
	movl	%ebx, (%rsi,%r14,4)
	addq	$1, %r14
.L8:
	addq	%r8, %rbp
	je	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L9:
	movl	(%rdi,%r14,4), %ebp
	movl	(%rsi,%r14,4), %ebx
	movl	4(%rsi,%r14,4), %eax
	cmpl	%ebp, %ebx
	cmovll	%ebx, %ebp
	movl	%ebp, (%rsi,%r14,4)
	movl	4(%rdi,%r14,4), %ebp
	cmpl	%ebp, %eax
	cmovll	%eax, %ebp
	movl	%ebp, 4(%rsi,%r14,4)
	addq	$2, %r14
	cmpq	%r14, %r8
	jne	 .L9
.L2:
	xorl	%eax, %eax
	testl	%r9d, %r9d
	jle	 .L10
nopw	%cs:(%rax,%rax)
	nop
.L11:
	movl	(%rsi,%rax,4), %ebp
	subl	(%rdi,%rax,4), %ebp
	movl	%ebp, (%rdx,%rax,4)
	movl	4(%rsi,%rax,4), %ebp
	subl	4(%rdi,%rax,4), %ebp
	movl	%ebp, 4(%rdx,%rax,4)
	movl	8(%rsi,%rax,4), %ebp
	subl	8(%rdi,%rax,4), %ebp
	movl	%ebp, 8(%rdx,%rax,4)
	movl	12(%rsi,%rax,4), %ebp
	subl	12(%rdi,%rax,4), %ebp
	movl	%ebp, 12(%rdx,%rax,4)
	movl	16(%rsi,%rax,4), %ebp
	subl	16(%rdi,%rax,4), %ebp
	movl	%ebp, 16(%rdx,%rax,4)
	movl	20(%rsi,%rax,4), %ebp
	subl	20(%rdi,%rax,4), %ebp
	movl	%ebp, 20(%rdx,%rax,4)
	movl	24(%rsi,%rax,4), %ebp
	subl	24(%rdi,%rax,4), %ebp
	movl	%ebp, 24(%rdx,%rax,4)
	movl	28(%rsi,%rax,4), %ebp
	subl	28(%rdi,%rax,4), %ebp
	movl	%ebp, 28(%rdx,%rax,4)
	addq	$8, %rax
	cmpq	%r10, %rax
	jb	 .L11
.L10:
	cmpl	%ecx, %eax
	jge	 .L12
	movl	%eax, %eax
	movq	%r8, %r11
	subq	%rax, %r11
	cmpq	$8, %r11
	jae	 .L13
.L17:
	movl	%r8d, %ebp
	subl	%eax, %ebp
	movq	%rax, %rcx
	notq	%rcx
	addq	%r8, %rcx
	andq	$3, %rbp
	je	 .L14
.L15:
	movl	(%rsi,%rax,4), %ebx
	subl	(%rdi,%rax,4), %ebx
	movl	%ebx, (%rdx,%rax,4)
	addq	$1, %rax
	addq	$-1, %rbp
	jne	 .L15
.L14:
	cmpq	$3, %rcx
	jb	 .L12
	nopl	(%rax)
.L16:
	movl	(%rsi,%rax,4), %ecx
	subl	(%rdi,%rax,4), %ecx
	movl	%ecx, (%rdx,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	subl	4(%rdi,%rax,4), %ecx
	movl	%ecx, 4(%rdx,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	subl	8(%rdi,%rax,4), %ecx
	movl	%ecx, 8(%rdx,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	subl	12(%rdi,%rax,4), %ecx
	movl	%ecx, 12(%rdx,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r8
	jne	 .L16
	jmp	 .L12
.L13:
	leaq	(%rdx,%rax,4), %rcx
	leaq	(%rdx,%r8,4), %rbp
	leaq	(%rsi,%rax,4), %r9
	leaq	(%rsi,%r8,4), %rbx
	leaq	(%rdi,%rax,4), %r10
	leaq	(%rdi,%r8,4), %r14
	cmpq	%rbx, %rcx
	setb	%r15b
	cmpq	%rbp, %r9
	setb	%bl
	cmpq	%r14, %rcx
	setb	%cl
	cmpq	%rbp, %r10
	setb	%r9b
	testb	%bl, %r15b
	jne	 .L17
	andb	%r9b, %cl
	jne	 .L17
	movq	%r11, %r9
	andq	$-8, %r9
	leaq	-8(%r9), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L18
	movq	%r10, %rbx
	andq	$-2, %rbx
	leaq	(%rdx,%rax,4), %r14
	addq	$48, %r14
	leaq	(%rdi,%rax,4), %r15
	addq	$48, %r15
	leaq	(%rsi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%ebp, %ebp
	nop
.L19:
	movdqu	-48(%rcx,%rbp,4), %xmm0
	movdqu	-32(%rcx,%rbp,4), %xmm1
	movdqu	-48(%r15,%rbp,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	-32(%r15,%rbp,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, -48(%r14,%rbp,4)
	movdqu	%xmm1, -32(%r14,%rbp,4)
	movdqu	-16(%rcx,%rbp,4), %xmm0
	movdqu	(%rcx,%rbp,4), %xmm1
	movdqu	-16(%r15,%rbp,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	(%r15,%rbp,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, -16(%r14,%rbp,4)
	movdqu	%xmm1, (%r14,%rbp,4)
	addq	$16, %rbp
	addq	$-2, %rbx
	jne	 .L19
	testb	$1, %r10b
	je	 .L20
.L23:
	addq	%rax, %rbp
	movdqu	(%rsi,%rbp,4), %xmm0
	movdqu	16(%rsi,%rbp,4), %xmm1
	movdqu	(%rdi,%rbp,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rdi,%rbp,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%rbp,4)
	movdqu	%xmm1, 16(%rdx,%rbp,4)
.L20:
	cmpq	%r9, %r11
	jne	 .L21
.L12:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L21:
	addq	%r9, %rax
	jmp	 .L17
.L5:
	xorl	%ebx, %ebx
	testb	$1, %r15b
	jne	 .L22
	jmp	 .L7
.L18:
	xorl	%ebp, %ebp
	testb	$1, %r10b
	jne	 .L23
	jmp	 .L20