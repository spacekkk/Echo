eq:
	.cfi_startproc
	movl	$1, %eax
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
	addq	$8, %r9
	cmpq	%r8, %r9
	jb	 .L3
.L1:
	cmpq	%rdx, %r9
	jae	 .L0
	nopw	(%rax,%rax)
.L4:
	movl	(%rdi,%r9,4), %ecx
	cmpl	(%rsi,%r9,4), %ecx
	jne	 .L2
	addq	$1, %r9
	cmpq	%r9, %rdx
	jne	 .L4
.L0:
	retq
.L2:
	xorl	%eax, %eax
	retq