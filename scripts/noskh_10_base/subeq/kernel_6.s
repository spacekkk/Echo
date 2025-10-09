subeq:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %ecx
	andl	$-8, %ecx
	je	 .L1
	movl	%ecx, %ecx
	xorl	%eax, %eax
	nopl	(%rax)
.L2:
	movl	(%rsi,%rax,4), %ebx
	subl	%ebx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ebx
	subl	%ebx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ebx
	subl	%ebx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ebx
	subl	%ebx, 12(%rdi,%rax,4)
	movl	16(%rsi,%rax,4), %ebx
	subl	%ebx, 16(%rdi,%rax,4)
	movl	20(%rsi,%rax,4), %ebx
	subl	%ebx, 20(%rdi,%rax,4)
	movl	24(%rsi,%rax,4), %ebx
	subl	%ebx, 24(%rdi,%rax,4)
	movl	28(%rsi,%rax,4), %ebx
	subl	%ebx, 28(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%rcx, %rax
	jb	 .L2
.L1:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L3
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r11,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L4
	leaq	(%rdi,%r11,4), %rcx
	leaq	(%rsi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jb	 .L3
.L4:
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L5
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rdi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rsi,%rax,4), %r14
	addq	$48, %r14
	xorl	%edx, %edx
	nopw	(%rax,%rax)
.L6:
	movdqu	-48(%r14,%rdx,4), %xmm0
	movdqu	-32(%r14,%rdx,4), %xmm1
	movdqu	-48(%rbx,%rdx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%rbx,%rdx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%rbx,%rdx,4), %xmm1
	movdqu	(%rbx,%rdx,4), %xmm3
	movdqu	%xmm2, -48(%rbx,%rdx,4)
	movdqu	%xmm0, -32(%rbx,%rdx,4)
	movdqu	-16(%r14,%rdx,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%r14,%rdx,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%rbx,%rdx,4)
	movdqu	%xmm3, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rcx
	jne	 .L6
	testb	$1, %r10b
	je	 .L7
.L11:
	addq	%rax, %rdx
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
.L7:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L3:
	movl	%r11d, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r11, %rcx
	andq	$3, %rdx
	je	 .L8
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L9:
	movl	(%rsi,%rax,4), %ebx
	subl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L9
.L8:
	cmpq	$3, %rcx
	jb	 .L0
nopw	%cs:(%rax,%rax)
.L10:
	movl	(%rsi,%rax,4), %ecx
	subl	%ecx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	subl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	subl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	subl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r11
	jne	 .L10
.L0:
	popq	%rbx
	popq	%r14
	retq
.L5:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L11
	jmp	 .L7