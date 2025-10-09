subeq:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	testb	$7, %dl
	je	 .L1
	movl	%edx, %eax
	andl	$7, %eax
	movl	(%rsi), %ecx
	subl	%ecx, (%rdi)
	cmpl	$1, %eax
	jne	 .L2
	addl	$-1, %edx
	jmp	 .L3
.L1:
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	movl	4(%rsi), %ecx
	subl	%ecx, 4(%rdi)
	cmpl	$2, %eax
	jne	 .L4
	addl	$-2, %edx
	jmp	 .L3
.L4:
	movl	8(%rsi), %ecx
	subl	%ecx, 8(%rdi)
	cmpl	$3, %eax
	jne	 .L5
	addl	$-3, %edx
	jmp	 .L3
.L5:
	movl	12(%rsi), %ecx
	subl	%ecx, 12(%rdi)
	cmpl	$4, %eax
	jne	 .L6
	addl	$-4, %edx
	jmp	 .L3
.L6:
	movl	16(%rsi), %ecx
	subl	%ecx, 16(%rdi)
	cmpl	$5, %eax
	jne	 .L7
	addl	$-5, %edx
	jmp	 .L3
.L7:
	movl	20(%rsi), %ecx
	subl	%ecx, 20(%rdi)
	cmpl	$6, %eax
	jne	 .L8
	addl	$-6, %edx
	jmp	 .L3
.L8:
	movl	24(%rsi), %ecx
	subl	%ecx, 24(%rdi)
	addl	$-7, %edx
.L3:
	cmpl	$8, %edx
	jb	 .L9
	movl	%eax, %eax
	nopw	(%rax,%rax)
.L10:
	movl	(%rsi,%rax,4), %ecx
	subl	%ecx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	subl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	subl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	subl	%ecx, 12(%rdi,%rax,4)
	movl	16(%rsi,%rax,4), %ecx
	subl	%ecx, 16(%rdi,%rax,4)
	movl	20(%rsi,%rax,4), %ecx
	subl	%ecx, 20(%rdi,%rax,4)
	movl	24(%rsi,%rax,4), %ecx
	subl	%ecx, 24(%rdi,%rax,4)
	movl	28(%rsi,%rax,4), %ecx
	subl	%ecx, 28(%rdi,%rax,4)
	addl	$-8, %edx
	addq	$8, %rax
	cmpl	$7, %edx
	ja	 .L10
.L9:
	testl	%edx, %edx
	je	 .L0
	movl	%eax, %eax
	leal	-1(%rdx), %r9d
	cmpl	$7, %r9d
	jb	 .L11
	leaq	(%rdi,%rax,4), %r8
	leaq	(%r9,%rax), %rcx
	leaq	(%rsi,%rcx,4), %rbx
	addq	$4, %rbx
	cmpq	%rbx, %r8
	jae	 .L12
	leaq	(%rdi,%rcx,4), %rcx
	addq	$4, %rcx
	leaq	(%rsi,%rax,4), %rbx
	cmpq	%rcx, %rbx
	jb	 .L11
.L12:
	addq	$1, %r9
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L13
	movq	%r10, %r11
	andq	$-2, %r11
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r14
	addq	$48, %r14
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L14:
	movdqu	-48(%r14,%rcx,4), %xmm0
	movdqu	-32(%r14,%rcx,4), %xmm1
	movdqu	-48(%rbx,%rcx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%rbx,%rcx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%rbx,%rcx,4), %xmm1
	movdqu	(%rbx,%rcx,4), %xmm3
	movdqu	%xmm2, -48(%rbx,%rcx,4)
	movdqu	%xmm0, -32(%rbx,%rcx,4)
	movdqu	-16(%r14,%rcx,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%r14,%rcx,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%rbx,%rcx,4)
	movdqu	%xmm3, (%rbx,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %r11
	jne	 .L14
	testb	$1, %r10b
	je	 .L15
.L17:
	addq	%rax, %rcx
	movdqu	(%rsi,%rcx,4), %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm1
	movdqu	(%rdi,%rcx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
.L15:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
	subl	%r8d, %edx
.L11:
	shlq	$2, %rax
	addl	$1, %edx
	nopw	(%rax,%rax)
.L16:
	movl	(%rsi,%rax), %ecx
	subl	%ecx, (%rdi,%rax)
	addq	$4, %rax
	addl	$-1, %edx
	cmpl	$1, %edx
	ja	 .L16
.L0:
	popq	%rbx
	popq	%r14
	retq
.L13:
	xorl	%ecx, %ecx
	testb	$1, %r10b
	jne	 .L17
	jmp	 .L15