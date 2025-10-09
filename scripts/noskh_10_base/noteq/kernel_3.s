noteq:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r8
	xorl	%r10d, %r10d
	andq	$-8, %r8
	je	 .L1
.L3:
	movl	(%rdi,%r10,4), %r9d
	movb	$1, %al
	cmpl	(%rsi,%r10,4), %r9d
	jne	 .L2
	movl	4(%rdi,%r10,4), %ecx
	cmpl	4(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	8(%rdi,%r10,4), %ecx
	cmpl	8(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	12(%rdi,%r10,4), %ecx
	cmpl	12(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	16(%rdi,%r10,4), %ecx
	cmpl	16(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	20(%rdi,%r10,4), %ecx
	cmpl	20(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	24(%rdi,%r10,4), %ecx
	cmpl	24(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	28(%rdi,%r10,4), %ecx
	cmpl	28(%rsi,%r10,4), %ecx
	jne	 .L2
	addq	$8, %r10
	cmpq	%r8, %r10
	jb	 .L3
.L1:
	cmpq	%rdx, %r10
	jae	 .L0
	addq	$-1, %rdx
	nop
.L5:
	movl	(%rdi,%r10,4), %r8d
	movl	(%rsi,%r10,4), %eax
	cmpl	%eax, %r8d
	jne	 .L4
	leaq	1(%r10), %rcx
	cmpq	%r10, %rdx
	movq	%rcx, %r10
	jne	 .L5
.L4:
	cmpl	%eax, %r8d
	setne	%al
.L2:
	retq
.L0:
	xorl	%eax, %eax
	retq