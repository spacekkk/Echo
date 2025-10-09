eq:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	cmpq	$8, %rdx
	jb	 .L1
	movl	$7, %r9d
	xorl	%eax, %eax
.L3:
	movl	-28(%rdi,%r9,4), %r8d
	cmpl	-28(%rsi,%r9,4), %r8d
	jne	 .L2
	movl	-24(%rdi,%r9,4), %ecx
	cmpl	-24(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	-20(%rdi,%r9,4), %ecx
	cmpl	-20(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	-16(%rdi,%r9,4), %ecx
	cmpl	-16(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	-12(%rdi,%r9,4), %ecx
	cmpl	-12(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	-8(%rdi,%r9,4), %ecx
	cmpl	-8(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	-4(%rdi,%r9,4), %ecx
	cmpl	-4(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	(%rdi,%r9,4), %ecx
	cmpl	(%rsi,%r9,4), %ecx
	jne	 .L2
	addq	$8, %r9
	cmpq	%rdx, %r9
	jb	 .L3
	addq	$-7, %r9
	cmpq	%rdx, %r9
	jb	 .L4
	jmp	 .L0
.L1:
	xorl	%r9d, %r9d
	cmpq	%rdx, %r9
	jae	 .L0
	nopl	(%rax)
.L4:
	movl	(%rdi,%r9,4), %eax
	cmpl	(%rsi,%r9,4), %eax
	jne	 .L5
	addq	$1, %r9
	cmpq	%r9, %rdx
	jne	 .L4
.L0:
	movl	$1, %eax
	retq
.L5:
	xorl	%eax, %eax
.L2:
	retq