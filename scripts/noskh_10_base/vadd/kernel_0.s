vadd:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	andl	$7, %r8d
	je	 .L1
	movl	(%rsi), %eax
	addl	(%rdi), %eax
	movl	%eax, (%rdx)
	cmpl	$1, %r8d
	je	 .L1
	movl	4(%rsi), %eax
	addl	4(%rdi), %eax
	movl	%eax, 4(%rdx)
	cmpl	$2, %r8d
	je	 .L1
	movl	8(%rsi), %eax
	addl	8(%rdi), %eax
	movl	%eax, 8(%rdx)
	cmpl	$3, %r8d
	je	 .L1
	movl	12(%rsi), %eax
	addl	12(%rdi), %eax
	movl	%eax, 12(%rdx)
	cmpl	$4, %r8d
	je	 .L1
	movl	16(%rsi), %eax
	addl	16(%rdi), %eax
	movl	%eax, 16(%rdx)
	cmpl	$5, %r8d
	je	 .L1
	movl	20(%rsi), %eax
	addl	20(%rdi), %eax
	movl	%eax, 20(%rdx)
	cmpl	$6, %r8d
	je	 .L1
	movl	24(%rsi), %eax
	addl	24(%rdi), %eax
	movl	%eax, 24(%rdx)
.L1:
	cmpl	$8, %ecx
	jl	 .L0
	movl	%r8d, %eax
	movslq	%ecx, %r8
	nopl	(%rax)
.L2:
	movl	(%rsi,%rax,4), %ecx
	addl	(%rdi,%rax,4), %ecx
	movl	%ecx, (%rdx,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	addl	4(%rdi,%rax,4), %ecx
	movl	%ecx, 4(%rdx,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	addl	8(%rdi,%rax,4), %ecx
	movl	%ecx, 8(%rdx,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	addl	12(%rdi,%rax,4), %ecx
	movl	%ecx, 12(%rdx,%rax,4)
	movl	16(%rsi,%rax,4), %ecx
	addl	16(%rdi,%rax,4), %ecx
	movl	%ecx, 16(%rdx,%rax,4)
	movl	20(%rsi,%rax,4), %ecx
	addl	20(%rdi,%rax,4), %ecx
	movl	%ecx, 20(%rdx,%rax,4)
	movl	24(%rsi,%rax,4), %ecx
	addl	24(%rdi,%rax,4), %ecx
	movl	%ecx, 24(%rdx,%rax,4)
	movl	28(%rsi,%rax,4), %ecx
	addl	28(%rdi,%rax,4), %ecx
	movl	%ecx, 28(%rdx,%rax,4)
	addq	$8, %rax
	cmpq	%r8, %rax
	jl	 .L2
.L0:
	retq