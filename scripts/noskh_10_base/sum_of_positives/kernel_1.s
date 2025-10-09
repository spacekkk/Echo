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
	leal	-1(%rcx), %r8d
	xorl	%r11d, %r11d
	xorl	%r9d, %r9d
	jmp	 .L2
	nopw	(%rax,%rax)
.L5:
	addq	$2, %r11
	cmpq	%r8, %r11
	jae	 .L3
.L2:
	movl	(%rdi,%r11,4), %r10d
	testl	%r10d, %r10d
	jle	 .L4
	movl	(%rsi,%r11,4), %eax
	cmpl	%eax, %r10d
	cmovgl	%r10d, %eax
	addl	%r10d, %eax
	movslq	%r9d, %r9
	movl	%eax, (%rdx,%r9,4)
	addl	$1, %r9d
.L4:
	movl	4(%rdi,%r11,4), %r10d
	testl	%r10d, %r10d
	jle	 .L5
	movl	4(%rsi,%r11,4), %eax
	cmpl	%eax, %r10d
	cmovgl	%r10d, %eax
	addl	%r10d, %eax
	movslq	%r9d, %r9
	movl	%eax, (%rdx,%r9,4)
	addl	$1, %r9d
	jmp	 .L5
.L3:
	testb	$1, %cl
	je	 .L0
	movslq	%r8d, %r8
	movl	(%rdi,%r8,4), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	(%rsi,%r8,4), %esi
	cmpl	%esi, %eax
	cmovgl	%eax, %esi
	addl	%eax, %esi
	movl	%ecx, %eax
	shrl	$31, %eax
	addl	%ecx, %eax
	sarl	%eax
	movl	%esi, (%rdx,%rax,4)
	retq