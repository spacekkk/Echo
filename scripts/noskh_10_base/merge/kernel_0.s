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
.L2:
	movslq	%r11d, %rbx
	addl	$1, %r11d
	movl	(%rdx,%rbx,4), %ebx
.L5:
	movl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r9
	je	 .L0
.L1:
	cmpl	%ecx, %r10d
	jge	 .L2
	movslq	%r10d, %rbx
	cmpl	%r8d, %r11d
	jge	 .L3
	movl	(%rsi,%rbx,4), %ebx
	movslq	%r11d, %rbp
	movl	(%rdx,%rbp,4), %ebp
	cmpl	%ebp, %ebx
	jle	 .L4
	addl	$1, %r11d
	movl	%ebp, %ebx
	jmp	 .L5
	nopl	(%rax,%rax)
.L3:
	addl	$1, %r10d
	movl	(%rsi,%rbx,4), %ebx
	jmp	 .L5
.L4:
	addl	$1, %r10d
	jmp	 .L5
.L0:
	popq	%rbx
	popq	%rbp
	retq