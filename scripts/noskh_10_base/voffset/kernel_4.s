voffset:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	movl	%esi, %r9d
	andl	$7, %r9d
	cmpq	$8, %rsi
	jb	 .L1
	movq	%rsi, %rax
	shrq	$3, %rax
	cmpq	$2, %rax
	movl	$1, %r8d
	cmovaeq	%rax, %r8
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	cmpq	$16, %rsi
	jae	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
.L2:
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L4:
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	movdqu	32(%rdi,%rcx,4), %xmm3
	movdqu	48(%rdi,%rcx,4), %xmm4
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx,4)
	paddd	%xmm0, %xmm2
	movdqu	%xmm2, 16(%rdi,%rcx,4)
	paddd	%xmm0, %xmm3
	movdqu	%xmm3, 32(%rdi,%rcx,4)
	paddd	%xmm0, %xmm4
	movdqu	%xmm4, 48(%rdi,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rax
	jne	 .L4
.L3:
	testb	$1, %r8b
	je	 .L1
	leaq	(,%rcx,4), %rax
	movdqu	(%rdi,%rcx,4), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rcx,4)
	orq	$16, %rax
	movdqu	(%rdi,%rax), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi,%rax)
.L1:
	testq	%r9, %r9
	je	 .L0
	andq	$-8, %rsi
	addl	%edx, (%rdi,%rsi,4)
	cmpl	$1, %r9d
	je	 .L0
	shlq	$2, %rsi
	movq	%rsi, %rax
	orq	$4, %rax
	addl	%edx, (%rdi,%rax)
	cmpl	$2, %r9d
	je	 .L0
	movq	%rsi, %rax
	orq	$8, %rax
	addl	%edx, (%rdi,%rax)
	cmpl	$3, %r9d
	je	 .L0
	movq	%rsi, %rax
	orq	$12, %rax
	addl	%edx, (%rdi,%rax)
	cmpl	$4, %r9d
	je	 .L0
	movq	%rsi, %rax
	orq	$16, %rax
	addl	%edx, (%rdi,%rax)
	cmpl	$5, %r9d
	je	 .L0
	movq	%rsi, %rax
	orq	$20, %rax
	addl	%edx, (%rdi,%rax)
	cmpl	$6, %r9d
	je	 .L0
	orq	$24, %rsi
	addl	%edx, (%rdi,%rsi)
.L0:
	retq