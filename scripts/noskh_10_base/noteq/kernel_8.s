noteq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	xorl	%r10d, %r10d
	movl	%edx, %r8d
	subl	$8, %r8d
	jae	 .L1
.L6:
	movl	$0, %eax
	cmpl	%edx, %r10d
	jge	 .L2
	movl	%r10d, %eax
	leaq	(%rsi,%rax,4), %r8
	leaq	(%rdi,%rax,4), %rsi
	xorl	%edi, %edi
	nopl	(%rax,%rax)
.L4:
	movl	(%rsi,%rdi,4), %ecx
	cmpl	(%r8,%rdi,4), %ecx
	jne	 .L3
	addq	$1, %rdi
	leal	(%rdi,%rax), %ecx
	cmpl	%edx, %ecx
	jl	 .L4
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%r10d, %r10d
	movl	$1, %eax
.L5:
	movl	(%rdi,%r10,4), %r9d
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
	cmpl	%r10d, %r8d
	jge	 .L5
	jmp	 .L6
.L3:
	movl	$1, %eax
.L2:
	retq