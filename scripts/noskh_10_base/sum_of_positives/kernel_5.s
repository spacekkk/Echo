sum_of_positives:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	cmpl	$1, %ecx
	jne	 .L1
	movl	(%rdi), %eax
	testl	%eax, %eax
	jle	 .L0
	cmpl	%eax, (%rsi)
	setl	%cl
	shll	%cl, %eax
	movl	%eax, (%rdx)
.L0:
	retq
.L1:
	movl	%r8d, %r9d
	xorl	%eax, %eax
	xorl	%r10d, %r10d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
.L5:
	leaq	2(%rax), %rcx
	addq	$3, %rax
	cmpq	%r9, %rax
	movq	%rcx, %rax
	jae	 .L3
.L2:
	movl	(%rdi,%rax,4), %r11d
	testl	%r11d, %r11d
	jle	 .L4
	cmpl	%r11d, (%rsi,%rax,4)
	setl	%cl
	shll	%cl, %r11d
	movslq	%r10d, %rcx
	addl	$1, %r10d
	movl	%r11d, (%rdx,%rcx,4)
.L4:
	movl	4(%rdi,%rax,4), %r11d
	testl	%r11d, %r11d
	jle	 .L5
	cmpl	%r11d, 4(%rsi,%rax,4)
	setl	%cl
	shll	%cl, %r11d
	movslq	%r10d, %rcx
	addl	$1, %r10d
	movl	%r11d, (%rdx,%rcx,4)
	jmp	 .L5
.L3:
	cmpl	%r8d, %ecx
	jge	 .L0
	movl	(%rdi,%rcx,4), %eax
	testl	%eax, %eax
	jle	 .L0
	cmpl	%eax, (%rsi,%rcx,4)
	setl	%cl
	shll	%cl, %eax
	movslq	%r10d, %rcx
	movl	%eax, (%rdx,%rcx,4)
	retq