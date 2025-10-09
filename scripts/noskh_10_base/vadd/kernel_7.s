vadd:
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
	movl	(%rdx,%r11,4), %r10d
	addl	(%rsi,%r11,4), %r10d
	subl	%r8d, %r9d
	leal	1(%r11), %r8d
	movl	%r10d, (%rdi,%r11,4)
	cmpl	$4, %r9d
	jl	 .L2
	movslq	%r8d, %r8
	movl	(%rdx,%r8,4), %eax
	addl	(%rsi,%r8,4), %eax
	movl	%eax, (%rdi,%r8,4)
	movl	8(%rdx,%r11,4), %eax
	addl	8(%rsi,%r11,4), %eax
	movl	%eax, 8(%rdi,%r11,4)
	movl	12(%rdx,%r11,4), %eax
	addl	12(%rsi,%r11,4), %eax
	movl	%eax, 12(%rdi,%r11,4)
	addl	$4, %r11d
	movl	%r11d, %r8d
	jmp	 .L2
.L0:
	retq