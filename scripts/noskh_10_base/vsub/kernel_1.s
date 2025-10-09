vsub:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jae	 .L1
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	movl	%eax, (%rdx)
	cmpl	$1, %ecx
	je	 .L0
	movl	4(%rdi), %eax
	subl	4(%rsi), %eax
	movl	%eax, 4(%rdx)
	cmpl	$2, %ecx
	je	 .L0
	movl	8(%rdi), %eax
	subl	8(%rsi), %eax
	movl	%eax, 8(%rdx)
	cmpl	$3, %ecx
	je	 .L0
	movl	12(%rdi), %eax
	subl	12(%rsi), %eax
	movl	%eax, 12(%rdx)
	cmpl	$4, %ecx
	je	 .L0
	movl	16(%rdi), %eax
	subl	16(%rsi), %eax
	movl	%eax, 16(%rdx)
	cmpl	$5, %ecx
	je	 .L0
	movl	20(%rdi), %eax
	subl	20(%rsi), %eax
	movl	%eax, 20(%rdx)
	cmpl	$6, %ecx
	je	 .L0
	movl	24(%rdi), %eax
	subl	24(%rsi), %eax
	movl	%eax, 24(%rdx)
	jmp	 .L0
.L1:
	leal	-8(%rcx), %r8d
	movl	$1, %ebx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L2:
	movl	%ebx, %r9d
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
	leal	1(%r9), %ebx
	cmpq	%r8, %rax
	jbe	 .L2
	cmpl	%ecx, %eax
	jge	 .L0
	andl	$-8, %eax
	movl	%ecx, %r14d
	movq	%r14, %r8
	subq	%rax, %r8
	cmpq	$8, %r8
	jae	 .L3
.L7:
	movl	%r14d, %ebx
	subl	%eax, %ebx
	movq	%rax, %r8
	notq	%r8
	addq	%r14, %r8
	andq	$3, %rbx
	je	 .L4
	nopl	(%rax,%rax)
.L5:
	movl	(%rdi,%rax,4), %ecx
	subl	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdx,%rax,4)
	addq	$1, %rax
	addq	$-1, %rbx
	jne	 .L5
.L4:
	cmpq	$3, %r8
	jb	 .L0
	nopl	(%rax)
.L6:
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
	cmpq	%rax, %r14
	jne	 .L6
	jmp	 .L0
.L3:
	leaq	(%rdx,%rax,4), %rcx
	leaq	(%rdx,%r14,4), %rbx
	leaq	(%rdi,%rax,4), %r10
	leaq	(%rdi,%r14,4), %r11
	leaq	(%rsi,%rax,4), %r15
	leaq	(%rsi,%r14,4), %r12
	cmpq	%r11, %rcx
	setb	%r11b
	cmpq	%rbx, %r10
	setb	%r10b
	cmpq	%r12, %rcx
	setb	%cl
	cmpq	%rbx, %r15
	setb	%bl
	testb	%r10b, %r11b
	jne	 .L7
	andb	%bl, %cl
	jne	 .L7
	movq	%r8, %r10
	andq	$-8, %r10
	leaq	-8(%r10), %rcx
	movq	%rcx, %r11
	shrq	$3, %r11
	addq	$1, %r11
	testq	%rcx, %rcx
	je	 .L8
	andl	$536870911, %r9d
	shlq	$3, %r9
	movq	%r14, %rbx
	subq	%r9, %rbx
	andq	$-8, %rbx
	addq	$-8, %rbx
	shrq	$3, %rbx
	addq	$1, %rbx
	andq	$-2, %rbx
	movl	$8, %r9d
	nopl	(%rax,%rax)
.L9:
	leaq	(%rax,%r9), %rcx
	movdqu	-32(%rdi,%rcx,4), %xmm0
	movdqu	-16(%rdi,%rcx,4), %xmm1
	movdqu	-32(%rsi,%rcx,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	-16(%rsi,%rcx,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, -32(%rdx,%rcx,4)
	movdqu	%xmm1, -16(%rdx,%rcx,4)
	movdqu	(%rdi,%rcx,4), %xmm0
	movdqu	16(%rdi,%rcx,4), %xmm1
	movdqu	(%rsi,%rcx,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%rcx,4)
	movdqu	%xmm1, 16(%rdx,%rcx,4)
	addq	$16, %r9
	addq	$-2, %rbx
	jne	 .L9
	addq	$-8, %r9
	jmp	 .L10
.L8:
	xorl	%r9d, %r9d
.L10:
	testb	$1, %r11b
	je	 .L11
	addq	%rax, %r9
	movdqu	(%rdi,%r9,4), %xmm0
	movdqu	16(%rdi,%r9,4), %xmm1
	movdqu	(%rsi,%r9,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rsi,%r9,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rdx,%r9,4)
	movdqu	%xmm1, 16(%rdx,%r9,4)
.L11:
	cmpq	%r10, %r8
	jne	 .L12
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.L12:
	addq	%r10, %rax
	jmp	 .L7