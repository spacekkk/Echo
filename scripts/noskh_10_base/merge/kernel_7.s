merge:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	leal	(%r8,%rcx), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	%eax, %r9d
	xorl	%eax, %eax
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	jmp	 .L1
	nopw	(%rax,%rax)
.L3:
	movl	%ebx, (%rdx,%rax,4)
	addl	$1, %r10d
	addq	$1, %rax
	cmpq	%rax, %r9
	je	 .L0
.L1:
	cmpl	%ecx, %r10d
	jge	 .L2
	movslq	%r10d, %rbx
	movl	(%rdi,%rbx,4), %ebx
	cmpl	%r8d, %r11d
	jge	 .L3
	movslq	%r11d, %rbp
	movl	(%rsi,%rbp,4), %ebp
	cmpl	%ebp, %ebx
	jle	 .L3
	jmp	 .L4
	nopl	(%rax)
.L2:
	movslq	%r11d, %rbx
	movl	(%rsi,%rbx,4), %ebp
.L4:
	movl	%ebp, (%rdx,%rax,4)
	addl	$1, %r11d
	addq	$1, %rax
	cmpq	%rax, %r9
	jne	 .L1
.L0:
	popq	%rbx
	popq	%rbp
	retq