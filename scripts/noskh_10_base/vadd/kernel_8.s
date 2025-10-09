vadd:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	andl	$3, %r8d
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
.L1:
	addl	$-4, %ecx
	cmpl	%ecx, %r8d
	jg	 .L0
	movl	%r8d, %eax
	movslq	%ecx, %r8
	nop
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
	addq	$4, %rax
	cmpq	%r8, %rax
	jle	 .L2
.L0:
	retq