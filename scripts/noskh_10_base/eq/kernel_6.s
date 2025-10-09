eq:
	.cfi_startproc
	movb	$1, %al
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r8
	xorl	%r9d, %r9d
	andq	$-8, %r8
	je	 .L1
.L3:
	movl	(%rdi,%r9,4), %ecx
	cmpl	(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	4(%rdi,%r9,4), %ecx
	cmpl	4(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	8(%rdi,%r9,4), %ecx
	cmpl	8(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	12(%rdi,%r9,4), %ecx
	cmpl	12(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	16(%rdi,%r9,4), %ecx
	cmpl	16(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	20(%rdi,%r9,4), %ecx
	cmpl	20(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	24(%rdi,%r9,4), %ecx
	cmpl	24(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	28(%rdi,%r9,4), %ecx
	cmpl	28(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	32(%rdi,%r9,4), %ecx
	cmpl	32(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	36(%rdi,%r9,4), %ecx
	cmpl	36(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	40(%rdi,%r9,4), %ecx
	cmpl	40(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	44(%rdi,%r9,4), %ecx
	cmpl	44(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	48(%rdi,%r9,4), %ecx
	cmpl	48(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	52(%rdi,%r9,4), %ecx
	cmpl	52(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	56(%rdi,%r9,4), %ecx
	cmpl	56(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	60(%rdi,%r9,4), %ecx
	cmpl	60(%rsi,%r9,4), %ecx
	jne	 .L2
	addq	$16, %r9
	cmpq	%r8, %r9
	jb	 .L3
.L1:
	cmpq	%rdx, %r9
	jae	 .L0
	addq	$-1, %rdx
	nopw	(%rax,%rax)
.L4:
	movl	(%rdi,%r9,4), %eax
	cmpl	(%rsi,%r9,4), %eax
	sete	%al
	jne	 .L0
	leaq	1(%r9), %rcx
	cmpq	%r9, %rdx
	movq	%rcx, %r9
	jne	 .L4
.L0:
	retq
.L2:
	xorl	%eax, %eax
	retq