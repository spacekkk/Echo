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
.L5:
	movslq	%r10d, %rbx
	addl	$1, %r10d
	movl	(%rsi,%rbx,4), %ebx
.L4:
	movl	%ebx, (%rdx,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r9
	je	 .L0
.L1:
	cmpl	%ecx, %r11d
	jge	 .L2
	cmpl	%r8d, %r10d
	jge	 .L2
	movslq	%r11d, %rbx
	movl	(%rdi,%rbx,4), %ebx
	movslq	%r10d, %rbp
	movl	(%rsi,%rbp,4), %ebp
	cmpl	%ebp, %ebx
	jge	 .L3
	addl	$1, %r11d
	jmp	 .L4
nopw	%cs:(%rax,%rax)
.L2:
	cmpl	%ecx, %r11d
	jge	 .L5
	movslq	%r11d, %rbx
	addl	$1, %r11d
	movl	(%rdi,%rbx,4), %ebx
	jmp	 .L4
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L3:
	addl	$1, %r10d
	movl	%ebp, %ebx
	jmp	 .L4
.L0:
	popq	%rbx
	popq	%rbp
	retq