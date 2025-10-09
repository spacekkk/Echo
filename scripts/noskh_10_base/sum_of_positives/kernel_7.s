sum_of_positives:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	cmpl	$1, %ecx
	jne	 .L1
	xorl	%r11d, %r11d
	xorl	%r10d, %r10d
.L3:
	testb	$1, %r8b
	je	 .L0
	movl	(%rdi,%r11,4), %edi
	testl	%edi, %edi
	jle	 .L0
	movl	(%rsi,%r11,4), %eax
	cmpl	%eax, %edi
	cmovgl	%edi, %eax
	addl	%edi, %eax
	movslq	%r10d, %rcx
	movl	%eax, (%rdx,%rcx,4)
.L0:
	retq
.L1:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%r11d, %r11d
	xorl	%r10d, %r10d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L5:
	addq	$2, %r11
	cmpq	%r11, %r9
	je	 .L3
.L2:
	movl	(%rdi,%r11,4), %ecx
	testl	%ecx, %ecx
	jle	 .L4
	movl	(%rsi,%r11,4), %eax
	cmpl	%eax, %ecx
	cmovgl	%ecx, %eax
	addl	%ecx, %eax
	movslq	%r10d, %rcx
	addl	$1, %r10d
	movl	%eax, (%rdx,%rcx,4)
.L4:
	movl	4(%rdi,%r11,4), %ecx
	testl	%ecx, %ecx
	jle	 .L5
	movl	4(%rsi,%r11,4), %eax
	cmpl	%eax, %ecx
	cmovgl	%ecx, %eax
	addl	%ecx, %eax
	movslq	%r10d, %rcx
	addl	$1, %r10d
	movl	%eax, (%rdx,%rcx,4)
	jmp	 .L5