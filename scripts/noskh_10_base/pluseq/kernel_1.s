pluseq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L2
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L2
.L1:
	xorl	%ecx, %ecx
.L9:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L3
nopw	%cs:(%rax,%rax)
.L4:
	movl	(%rsi,%rcx,4), %eax
	addl	%eax, (%rdi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L4
.L3:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L5:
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
	jne	 .L5
	jmp	 .L0
.L2:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L6
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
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
	jne	 .L7
	testb	$1, %r8b
	je	 .L8
.L10:
	movdqu	(%rsi,%rdx,4), %xmm0
	movdqu	16(%rsi,%rdx,4), %xmm1
	movdqu	(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
.L8:
	cmpq	%r9, %rcx
	jne	 .L9
.L0:
	retq
.L6:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L10
	jmp	 .L8