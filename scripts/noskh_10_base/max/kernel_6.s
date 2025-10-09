max:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	movq	%rsi, %r8
	andq	$-4, %r8
	je	 .L1
	movl	$2147483648, %r9d
	movq	$-1, %rax
	xorl	%ecx, %ecx
	jmp	 .L2
	nopw	(%rax,%rax)
.L6:
	movl	%edx, %r9d
	addq	$4, %rcx
	cmpq	%r8, %rcx
	jae	 .L3
.L2:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r9d, %edx
	cmovgl	%edx, %r9d
	movl	4(%rdi,%rcx,4), %r10d
	cmovgq	%rcx, %rax
	cmpl	%r9d, %r10d
	jg	 .L4
	movl	%r9d, %r10d
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	jle	 .L5
.L8:
	leaq	2(%rcx), %rax
	movl	12(%rdi,%rcx,4), %r9d
	cmpl	%edx, %r9d
	jle	 .L6
	jmp	 .L7
.L4:
	leaq	1(%rcx), %rax
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	jg	 .L8
.L5:
	movl	%r10d, %edx
	movl	12(%rdi,%rcx,4), %r9d
	cmpl	%edx, %r9d
	jle	 .L6
.L7:
	leaq	3(%rcx), %rax
	addq	$4, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
.L3:
	andq	$3, %rsi
	jne	 .L9
.L10:
	retq
.L0:
	movq	$-1, %rax
	retq
.L1:
	xorl	%ecx, %ecx
	movq	$-1, %rax
	movl	$2147483648, %r9d
	andq	$3, %rsi
	je	 .L10
.L9:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r9d, %edx
	cmovgl	%edx, %r9d
	cmovgq	%rcx, %rax
	cmpq	$1, %rsi
	je	 .L10
	leaq	1(%rcx), %r8
	movl	4(%rdi,%rcx,4), %edx
	cmpl	%r9d, %edx
	cmovgq	%r8, %rax
	cmpq	$2, %rsi
	je	 .L10
	leaq	2(%rcx), %rsi
	cmpl	%r9d, %edx
	cmovgl	%edx, %r9d
	cmpl	%r9d, 8(%rdi,%rcx,4)
	cmovgq	%rsi, %rax
	retq