vmul:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	andl	$7, %r8d
	cmpl	$8, %ecx
	jae	 .L1
	xorl	%ecx, %ecx
	testl	%r8d, %r8d
	jne	 .L2
.L0:
	retq
.L1:
	shrl	$3, %ecx
	xorl	%r9d, %r9d
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movslq	%r9d, %r9
	movl	(%rsi,%r9,4), %eax
	imull	(%rdi,%r9,4), %eax
	movl	%eax, (%rdx,%r9,4)
	movl	4(%rsi,%r9,4), %eax
	imull	4(%rdi,%r9,4), %eax
	movl	%eax, 4(%rdx,%r9,4)
	movl	8(%rsi,%r9,4), %eax
	imull	8(%rdi,%r9,4), %eax
	movl	%eax, 8(%rdx,%r9,4)
	movl	12(%rsi,%r9,4), %eax
	imull	12(%rdi,%r9,4), %eax
	movl	%eax, 12(%rdx,%r9,4)
	movl	16(%rsi,%r9,4), %eax
	imull	16(%rdi,%r9,4), %eax
	movl	%eax, 16(%rdx,%r9,4)
	movl	20(%rsi,%r9,4), %eax
	imull	20(%rdi,%r9,4), %eax
	movl	%eax, 20(%rdx,%r9,4)
	movl	24(%rsi,%r9,4), %eax
	imull	24(%rdi,%r9,4), %eax
	movl	%eax, 24(%rdx,%r9,4)
	movl	28(%rsi,%r9,4), %eax
	imull	28(%rdi,%r9,4), %eax
	movl	%eax, 28(%rdx,%r9,4)
	addq	$8, %r9
	addl	$-1, %ecx
	jne	 .L3
	movslq	%r9d, %rcx
	testl	%r8d, %r8d
	je	 .L0
.L2:
	movl	(%rsi,%rcx,4), %eax
	imull	(%rdi,%rcx,4), %eax
	movl	%eax, (%rdx,%rcx,4)
	cmpl	$1, %r8d
	je	 .L0
	movl	4(%rsi,%rcx,4), %eax
	imull	4(%rdi,%rcx,4), %eax
	movl	%eax, 4(%rdx,%rcx,4)
	cmpl	$2, %r8d
	je	 .L0
	movl	8(%rsi,%rcx,4), %eax
	imull	8(%rdi,%rcx,4), %eax
	movl	%eax, 8(%rdx,%rcx,4)
	cmpl	$3, %r8d
	je	 .L0
	movl	12(%rsi,%rcx,4), %eax
	imull	12(%rdi,%rcx,4), %eax
	movl	%eax, 12(%rdx,%rcx,4)
	cmpl	$4, %r8d
	je	 .L0
	movl	16(%rsi,%rcx,4), %eax
	imull	16(%rdi,%rcx,4), %eax
	movl	%eax, 16(%rdx,%rcx,4)
	cmpl	$5, %r8d
	je	 .L0
	movl	20(%rsi,%rcx,4), %eax
	imull	20(%rdi,%rcx,4), %eax
	movl	%eax, 20(%rdx,%rcx,4)
	cmpl	$6, %r8d
	je	 .L0
	movl	24(%rsi,%rcx,4), %eax
	imull	24(%rdi,%rcx,4), %eax
	movl	%eax, 24(%rdx,%rcx,4)
	retq