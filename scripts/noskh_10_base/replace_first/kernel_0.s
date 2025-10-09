replace_first:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	movl	(%rdi), %r8d
	cmpq	$8, %rsi
	jb	 .L1
	movl	%esi, %ecx
	andl	$7, %ecx
	andq	$-8, %rsi
	je	 .L2
	addq	$-1, %rsi
	movq	%rsi, %rax
	shrq	$3, %rax
	addq	$1, %rax
	cmpq	$7, %rsi
	jne	 .L3
	xorl	%edx, %edx
	jmp	 .L4
.L1:
	movl	%r8d, (%rdi)
	cmpq	$1, %rsi
	je	 .L0
	movl	%r8d, 4(%rdi)
	cmpq	$2, %rsi
	je	 .L0
	movl	%r8d, 8(%rdi)
	cmpq	$3, %rsi
	je	 .L0
	movl	%r8d, 12(%rdi)
	cmpq	$4, %rsi
	je	 .L0
	movl	%r8d, 16(%rdi)
	cmpq	$5, %rsi
	je	 .L0
	movl	%r8d, 20(%rdi)
	cmpq	$6, %rsi
	je	 .L0
	movl	%r8d, 24(%rdi)
	jmp	 .L0
.L2:
	xorl	%edx, %edx
	jmp	 .L5
.L3:
	movq	%rax, %rsi
	andq	$-2, %rsi
	movd	%r8d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%edx, %edx
	nopl	(%rax)
.L6:
	movdqu	%xmm0, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
	movdqu	%xmm0, 32(%rdi,%rdx,4)
	movdqu	%xmm0, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rsi
	jne	 .L6
.L4:
	testb	$1, %al
	je	 .L5
	leaq	(,%rdx,4), %rax
	movd	%r8d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movdqu	%xmm0, (%rdi,%rdx,4)
	orq	$16, %rax
	movdqu	%xmm0, (%rdi,%rax)
	addq	$8, %rdx
.L5:
	testq	%rcx, %rcx
	je	 .L0
	movl	%r8d, (%rdi,%rdx,4)
	cmpl	$1, %ecx
	je	 .L0
	movl	%r8d, 4(%rdi,%rdx,4)
	cmpl	$2, %ecx
	je	 .L0
	movl	%r8d, 8(%rdi,%rdx,4)
	cmpl	$3, %ecx
	je	 .L0
	movl	%r8d, 12(%rdi,%rdx,4)
	cmpl	$4, %ecx
	je	 .L0
	movl	%r8d, 16(%rdi,%rdx,4)
	cmpl	$5, %ecx
	je	 .L0
	movl	%r8d, 20(%rdi,%rdx,4)
	cmpl	$6, %ecx
	jne	 .L7
.L0:
	retq
.L7:
	movl	%r8d, 24(%rdi,%rdx,4)
	retq