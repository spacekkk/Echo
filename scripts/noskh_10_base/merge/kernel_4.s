merge:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	leal	(%r8,%rdx), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	%eax, %r9d
	xorl	%eax, %eax
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	jmp	 .L1
	nopw	(%rax,%rax)
.L2:
	movslq	%r10d, %rbx
	addl	$1, %r10d
	movl	(%rcx,%rbx,4), %ebx
.L5:
	movl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r9
	je	 .L0
.L1:
	cmpl	%edx, %r11d
	jge	 .L2
	movslq	%r11d, %rbx
	cmpl	%r8d, %r10d
	jge	 .L3
	movl	(%rsi,%rbx,4), %ebx
	movslq	%r10d, %rbp
	movl	(%rcx,%rbp,4), %ebp
	cmpl	%ebp, %ebx
	jle	 .L4
	addl	$1, %r10d
	movl	%ebp, %ebx
	jmp	 .L5
	nopl	(%rax,%rax)
.L3:
	addl	$1, %r11d
	movl	(%rsi,%rbx,4), %ebx
	jmp	 .L5
.L4:
	addl	$1, %r11d
	jmp	 .L5
.L0:
	popq	%rbx
	popq	%rbp
	retq