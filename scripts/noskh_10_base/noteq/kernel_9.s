noteq:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	xorl	%r8d, %r8d
.L3:
	leaq	8(%r8), %r10
	cmpq	%rdx, %r10
	ja	 .L1
	movl	(%rdi,%r8,4), %r9d
	movb	$1, %al
	cmpl	(%rsi,%r8,4), %r9d
	jne	 .L2
	movl	-28(%rdi,%r10,4), %ecx
	cmpl	-28(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	-24(%rdi,%r10,4), %ecx
	cmpl	-24(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	-20(%rdi,%r10,4), %ecx
	cmpl	-20(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	-16(%rdi,%r10,4), %ecx
	cmpl	-16(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	-12(%rdi,%r10,4), %ecx
	cmpl	-12(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	-8(%rdi,%r10,4), %ecx
	cmpl	-8(%rsi,%r10,4), %ecx
	jne	 .L2
	movl	-4(%rdi,%r10,4), %ecx
	movq	%r10, %r8
	cmpl	-4(%rsi,%r10,4), %ecx
	je	 .L3
.L2:
	retq
.L1:
	cmpq	%rdx, %r8
	jae	 .L0
	addq	$-1, %rdx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movl	(%rdi,%r8,4), %eax
	movl	(%rsi,%r8,4), %ecx
	cmpl	%ecx, %eax
	jne	 .L4
	leaq	1(%r8), %r9
	cmpq	%r8, %rdx
	movq	%r9, %r8
	jne	 .L5
.L4:
	cmpl	%ecx, %eax
	setne	%al
	retq
.L0:
	xorl	%eax, %eax
	retq