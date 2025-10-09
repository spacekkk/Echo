sum_of_positives:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$1, %ecx
	jne	 .L1
	movl	(%rdi), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	(%rsi), %ecx
	cmpl	%ecx, %eax
	cmovgl	%eax, %ecx
	addl	%eax, %ecx
	movl	%ecx, (%rdx)
.L0:
	retq
.L1:
	leal	-1(%rcx), %r9d
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	jmp	 .L2
	nopw	(%rax,%rax)
.L5:
	addq	$2, %r10
	cmpq	%r9, %r10
	jae	 .L3
.L2:
	movl	(%rdi,%r10,4), %r11d
	testl	%r11d, %r11d
	jle	 .L4
	movl	(%rsi,%r10,4), %eax
	cmpl	%eax, %r11d
	cmovgl	%r11d, %eax
	addl	%r11d, %eax
	movslq	%r8d, %r11
	addl	$1, %r8d
	movl	%eax, (%rdx,%r11,4)
.L4:
	movl	4(%rdi,%r10,4), %r11d
	testl	%r11d, %r11d
	jle	 .L5
	movl	4(%rsi,%r10,4), %eax
	cmpl	%eax, %r11d
	cmovgl	%r11d, %eax
	addl	%r11d, %eax
	movslq	%r8d, %r11
	addl	$1, %r8d
	movl	%eax, (%rdx,%r11,4)
	jmp	 .L5
.L3:
	cmpl	%ecx, %r10d
	jge	 .L0
	andl	$-2, %r10d
	movl	(%rdi,%r10,4), %ecx
	testl	%ecx, %ecx
	jle	 .L0
	movl	(%rsi,%r10,4), %eax
	cmpl	%eax, %ecx
	cmovgl	%ecx, %eax
	addl	%ecx, %eax
	movslq	%r8d, %rcx
	movl	%eax, (%rdx,%rcx,4)
	retq