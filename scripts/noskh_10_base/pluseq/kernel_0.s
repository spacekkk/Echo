pluseq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L2
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L2
.L1:
	cmpl	$8, %edx
	jb	 .L3
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L4
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L4
.L3:
	xorl	%ecx, %ecx
.L12:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L5
	nopl	(%rax)
.L6:
	movl	(%rsi,%rcx,4), %eax
	addl	%eax, (%rdi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L6
.L5:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L7:
	movl	(%rsi,%rcx,4), %eax
	addl	%eax, (%rdi,%rcx,4)
	movl	4(%rsi,%rcx,4), %eax
	addl	%eax, 4(%rdi,%rcx,4)
	movl	8(%rsi,%rcx,4), %eax
	addl	%eax, 8(%rdi,%rcx,4)
	movl	12(%rsi,%rcx,4), %eax
	addl	%eax, 12(%rdi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r9
	jne	 .L7
	jmp	 .L0
.L2:
	movl	%edx, %r8d
	andl	$7, %r8d
	shrl	$3, %edx
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L8:
	movl	(%rsi,%rax), %ecx
	addl	%ecx, (%rdi,%rax)
	movl	4(%rsi,%rax), %ecx
	addl	%ecx, 4(%rdi,%rax)
	movl	8(%rsi,%rax), %ecx
	addl	%ecx, 8(%rdi,%rax)
	movl	12(%rsi,%rax), %ecx
	addl	%ecx, 12(%rdi,%rax)
	movl	16(%rsi,%rax), %ecx
	addl	%ecx, 16(%rdi,%rax)
	movl	20(%rsi,%rax), %ecx
	addl	%ecx, 20(%rdi,%rax)
	movl	24(%rsi,%rax), %ecx
	addl	%ecx, 24(%rdi,%rax)
	movl	28(%rsi,%rax), %ecx
	addl	%ecx, 28(%rdi,%rax)
	addq	$32, %rax
	addl	$-1, %edx
	jne	 .L8
	testl	%r8d, %r8d
	je	 .L0
	movl	(%rsi,%rax), %ecx
	addl	%ecx, (%rdi,%rax)
	cmpl	$1, %r8d
	je	 .L0
	movl	4(%rsi,%rax), %ecx
	addl	%ecx, 4(%rdi,%rax)
	cmpl	$2, %r8d
	je	 .L0
	movl	8(%rsi,%rax), %ecx
	addl	%ecx, 8(%rdi,%rax)
	cmpl	$3, %r8d
	je	 .L0
	movl	12(%rsi,%rax), %ecx
	addl	%ecx, 12(%rdi,%rax)
	cmpl	$4, %r8d
	je	 .L0
	movl	16(%rsi,%rax), %ecx
	addl	%ecx, 16(%rdi,%rax)
	cmpl	$5, %r8d
	je	 .L0
	movl	20(%rsi,%rax), %ecx
	addl	%ecx, 20(%rdi,%rax)
	cmpl	$6, %r8d
	je	 .L0
	movl	24(%rsi,%rax), %ecx
	addl	%ecx, 24(%rdi,%rax)
	retq
.L4:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L9
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
	nopw	(%rax,%rax)
.L10:
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	32(%rdi,%rdx,4), %xmm1
	movdqu	48(%rdi,%rdx,4), %xmm3
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
	movdqu	32(%rsi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	48(%rsi,%rdx,4), %xmm1
	paddd	%xmm3, %xmm1
	movdqu	%xmm0, 32(%rdi,%rdx,4)
	movdqu	%xmm1, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L10
	testb	$1, %r8b
	je	 .L11
.L13:
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
.L11:
	cmpq	%r9, %rcx
	jne	 .L12
.L0:
	retq
.L9:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L13
	jmp	 .L11