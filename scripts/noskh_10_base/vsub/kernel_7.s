vsub:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	xorl	%r8d, %r8d
	jmp	 .L1
	nopl	(%rax)
.L2:
	cmpl	%ecx, %r8d
	jge	 .L0
.L1:
	movl	%ecx, %r9d
	movslq	%r8d, %r11
	movl	(%rdi,%r11,4), %r10d
	subl	(%rsi,%r11,4), %r10d
	subl	%r8d, %r9d
	leal	1(%r11), %r8d
	movl	%r10d, (%rdx,%r11,4)
	cmpl	$8, %r9d
	jl	 .L2
	movslq	%r8d, %r8
	movl	(%rdi,%r8,4), %eax
	subl	(%rsi,%r8,4), %eax
	movl	%eax, (%rdx,%r8,4)
	movl	8(%rdi,%r11,4), %eax
	subl	8(%rsi,%r11,4), %eax
	movl	%eax, 8(%rdx,%r11,4)
	movl	12(%rdi,%r11,4), %eax
	subl	12(%rsi,%r11,4), %eax
	movl	%eax, 12(%rdx,%r11,4)
	movl	16(%rdi,%r11,4), %eax
	subl	16(%rsi,%r11,4), %eax
	movl	%eax, 16(%rdx,%r11,4)
	movl	20(%rdi,%r11,4), %eax
	subl	20(%rsi,%r11,4), %eax
	movl	%eax, 20(%rdx,%r11,4)
	movl	24(%rdi,%r11,4), %eax
	subl	24(%rsi,%r11,4), %eax
	movl	%eax, 24(%rdx,%r11,4)
	movl	28(%rdi,%r11,4), %eax
	subl	28(%rsi,%r11,4), %eax
	movl	%eax, 28(%rdx,%r11,4)
	addl	$8, %r11d
	movl	%r11d, %r8d
	jmp	 .L2
.L0:
	retq