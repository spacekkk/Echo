dag_src:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	leal	7(%rdx), %r8d
	andl	$-8, %r8d
	xorl	%r10d, %r10d
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	jmp	 .L1
	nopw	(%rax,%rax)
.L4:
	addq	$8, %r10
	cmpq	%r10, %r8
	je	 .L2
.L1:
	cmpl	%edx, %r10d
	jge	 .L3
	xorl	%ecx, %ecx
	cmpl	$0, (%rdi,%r10,4)
	setne	%cl
	orq	%rcx, %r9
	leal	1(%r10), %ecx
	cmpl	%edx, %ecx
	jge	 .L3
	xorl	%ecx, %ecx
	cmpl	$0, 4(%rdi,%r10,4)
	setne	%cl
	addq	%rcx, %rcx
	orq	%rcx, %r9
	leal	2(%r10), %ecx
	cmpl	%edx, %ecx
	jge	 .L3
	xorl	%ecx, %ecx
	cmpl	$0, 8(%rdi,%r10,4)
	setne	%cl
	shlq	$2, %rcx
	orq	%rcx, %r9
	leal	3(%r10), %ecx
	cmpl	%edx, %ecx
	jge	 .L3
	xorl	%ecx, %ecx
	cmpl	$0, 12(%rdi,%r10,4)
	setne	%cl
	shlq	$3, %rcx
	orq	%rcx, %r9
	leal	4(%r10), %ecx
	cmpl	%edx, %ecx
	jge	 .L3
	xorl	%ecx, %ecx
	cmpl	$0, 16(%rdi,%r10,4)
	setne	%cl
	shlq	$4, %rcx
	orq	%rcx, %r9
	leal	5(%r10), %ecx
	cmpl	%edx, %ecx
	jge	 .L3
	xorl	%ecx, %ecx
	cmpl	$0, 20(%rdi,%r10,4)
	setne	%cl
	shlq	$5, %rcx
	orq	%rcx, %r9
	leal	6(%r10), %ecx
	cmpl	%edx, %ecx
	jge	 .L3
	xorl	%ecx, %ecx
	cmpl	$0, 24(%rdi,%r10,4)
	setne	%cl
	shlq	$6, %rcx
	orq	%rcx, %r9
	leal	7(%r10), %ecx
	cmpl	%edx, %ecx
	jge	 .L3
	xorl	%ecx, %ecx
	cmpl	$0, 28(%rdi,%r10,4)
	setne	%cl
	shlq	$7, %rcx
	orq	%rcx, %r9
.L3:
	leaq	-1(%r9), %rcx
	testq	%rcx, %r9
	jne	 .L4
	movslq	%eax, %rcx
	addl	$1, %eax
	movl	%r10d, (%rsi,%rcx,4)
	jmp	 .L4
.L2:
	retq
.L0:
	xorl	%eax, %eax
	retq