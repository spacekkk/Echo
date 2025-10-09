sum_of_positives:
	.cfi_startproc
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$1, %ecx
	jne	 .L1
	movl	(%rdi), %eax
	testl	%eax, %eax
	jle	 .L0
	xorl	%ecx, %ecx
	cmpl	%eax, (%rsi)
	cmovlel	%eax, %ecx
	addl	%eax, %ecx
	movl	%ecx, (%rdx)
.L0:
	popq	%rbx
	retq
.L1:
	leal	-1(%rcx), %r9d
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	xorl	%r8d, %r8d
	jmp	 .L2
	nopl	(%rax)
.L5:
	addq	$2, %r11
	cmpq	%r9, %r11
	jae	 .L3
.L2:
	movl	(%rdi,%r11,4), %eax
	testl	%eax, %eax
	jle	 .L4
	cmpl	%eax, (%rsi,%r11,4)
	movl	%eax, %ebx
	cmovgl	%r10d, %ebx
	addl	%eax, %ebx
	movslq	%r8d, %rax
	addl	$1, %r8d
	movl	%ebx, (%rdx,%rax,4)
.L4:
	movl	4(%rdi,%r11,4), %eax
	testl	%eax, %eax
	jle	 .L5
	cmpl	%eax, 4(%rsi,%r11,4)
	movl	%eax, %ebx
	cmovgl	%r10d, %ebx
	addl	%eax, %ebx
	movslq	%r8d, %rax
	addl	$1, %r8d
	movl	%ebx, (%rdx,%rax,4)
	jmp	 .L5
.L3:
	cmpl	%ecx, %r11d
	jge	 .L0
	andl	$-2, %r11d
	movl	(%rdi,%r11,4), %ecx
	testl	%ecx, %ecx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	%ecx, (%rsi,%r11,4)
	cmovlel	%ecx, %eax
	addl	%ecx, %eax
	movslq	%r8d, %rcx
	movl	%eax, (%rdx,%rcx,4)
	popq	%rbx
	retq