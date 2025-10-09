eq:
	.cfi_startproc
	movl	$1, %eax
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	andl	$-8, %r9d
	cmpl	$8, %edx
	jb	 .L1
	movl	%r9d, %r8d
	xorl	%r10d, %r10d
.L3:
	movl	(%rdi,%r10,4), %ecx
	cmpl	(%rsi,%r10,4), %ecx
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
	cmpl	%edx, %r9d
	jge	 .L0
	movslq	%r9d, %rcx
	movl	(%rdi,%rcx,4), %r8d
	xorl	%eax, %eax
	cmpl	(%rsi,%rcx,4), %r8d
	jne	 .L0
	movslq	%edx, %r8
	orq	$1, %rcx
	notl	%r9d
	addl	%edx, %r9d
	nopw	(%rax,%rax)
.L5:
	movq	%rcx, %rdx
	subl	$1, %r9d
	jb	 .L4
	movl	(%rdi,%rdx,4), %eax
	leaq	1(%rdx), %rcx
	cmpl	(%rsi,%rdx,4), %eax
	je	 .L5
.L4:
	xorl	%eax, %eax
	cmpq	%r8, %rdx
	setge	%al
.L0:
	retq
.L2:
	xorl	%eax, %eax
	retq