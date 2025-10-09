sum_of_positives:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	xorl	%r8d, %r8d
	cmpl	$1, %ecx
	jne	 .L1
	xorl	%r10d, %r10d
	jmp	 .L2
.L1:
	movl	%ecx, %eax
	movl	$0, %r10d
	andl	$-2, %eax
	je	 .L2
	movl	%eax, %r9d
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	jmp	 .L3
	nopl	(%rax)
.L5:
	addq	$2, %r10
	cmpq	%r9, %r10
	jae	 .L2
.L3:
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
.L2:
	cmpl	%ecx, %r10d
	jge	 .L0
	movl	%r10d, %ecx
	movl	(%rdi,%rcx,4), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	(%rsi,%rcx,4), %ecx
	cmpl	%ecx, %eax
	cmovgl	%eax, %ecx
	addl	%eax, %ecx
	movslq	%r8d, %rax
	movl	%ecx, (%rdx,%rax,4)
.L0:
	retq