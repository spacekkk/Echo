vmul:
	.cfi_startproc
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	leal	-16(%rcx), %r9d
	leal	-4(%rcx), %r8d
	xorl	%r10d, %r10d
	jmp	 .L1
	nopl	(%rax)
.L2:
	movl	(%rsi,%rbx,4), %eax
	imull	(%rdi,%rbx,4), %eax
	movl	%eax, (%rdx,%rbx,4)
	movl	4(%rsi,%rbx,4), %eax
	imull	4(%rdi,%rbx,4), %eax
	movl	%eax, 4(%rdx,%rbx,4)
	movl	8(%rsi,%rbx,4), %eax
	imull	8(%rdi,%rbx,4), %eax
	movl	%eax, 8(%rdx,%rbx,4)
	movl	12(%rsi,%rbx,4), %eax
	imull	12(%rdi,%rbx,4), %eax
	movl	%eax, 12(%rdx,%rbx,4)
	movl	16(%rsi,%rbx,4), %eax
	imull	16(%rdi,%rbx,4), %eax
	movl	%eax, 16(%rdx,%rbx,4)
	movl	20(%rsi,%rbx,4), %eax
	imull	20(%rdi,%rbx,4), %eax
	movl	%eax, 20(%rdx,%rbx,4)
	movl	24(%rsi,%rbx,4), %eax
	imull	24(%rdi,%rbx,4), %eax
	movl	%eax, 24(%rdx,%rbx,4)
	movl	28(%rsi,%rbx,4), %eax
	imull	28(%rdi,%rbx,4), %eax
	movl	%eax, 28(%rdx,%rbx,4)
	movl	32(%rsi,%rbx,4), %eax
	imull	32(%rdi,%rbx,4), %eax
	movl	%eax, 32(%rdx,%rbx,4)
	movl	36(%rsi,%rbx,4), %eax
	imull	36(%rdi,%rbx,4), %eax
	movl	%eax, 36(%rdx,%rbx,4)
	movl	40(%rsi,%rbx,4), %eax
	imull	40(%rdi,%rbx,4), %eax
	movl	%eax, 40(%rdx,%rbx,4)
	movl	44(%rsi,%rbx,4), %eax
	imull	44(%rdi,%rbx,4), %eax
	movl	%eax, 44(%rdx,%rbx,4)
	movl	48(%rsi,%rbx,4), %eax
	imull	48(%rdi,%rbx,4), %eax
	movl	%eax, 48(%rdx,%rbx,4)
	movl	52(%rsi,%rbx,4), %eax
	imull	52(%rdi,%rbx,4), %eax
	movl	%eax, 52(%rdx,%rbx,4)
	movl	56(%rsi,%rbx,4), %eax
	imull	56(%rdi,%rbx,4), %eax
	movl	%eax, 56(%rdx,%rbx,4)
	addq	$15, %rbx
	movl	$16, %r11d
.L4:
	movl	(%rsi,%rbx,4), %eax
	imull	(%rdi,%rbx,4), %eax
	movl	%eax, (%rdx,%rbx,4)
.L3:
	addl	%r11d, %r10d
	cmpl	%ecx, %r10d
	jge	 .L0
.L1:
	movslq	%r10d, %rbx
	cmpl	%r9d, %r10d
	jle	 .L2
	movl	(%rsi,%rbx,4), %eax
	imull	(%rdi,%rbx,4), %eax
	movl	%eax, (%rdx,%rbx,4)
	movl	$1, %r11d
	cmpl	%r8d, %r10d
	jg	 .L3
	movl	4(%rsi,%rbx,4), %eax
	imull	4(%rdi,%rbx,4), %eax
	movl	%eax, 4(%rdx,%rbx,4)
	movl	8(%rsi,%rbx,4), %eax
	imull	8(%rdi,%rbx,4), %eax
	movl	%eax, 8(%rdx,%rbx,4)
	addq	$3, %rbx
	movl	$4, %r11d
	jmp	 .L4
.L0:
	popq	%rbx
	retq