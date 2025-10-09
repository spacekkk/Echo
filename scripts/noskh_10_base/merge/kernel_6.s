merge:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	leal	(%rcx,%rsi), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	%eax, %r9d
	xorl	%eax, %eax
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	jmp	 .L1
nopw	%cs:(%rax,%rax)
.L2:
	movslq	%r11d, %rbx
	movl	(%rdi,%rbx,4), %ebx
.L4:
	addl	$1, %r11d
	movl	%ebx, (%r8,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r9
	je	 .L0
.L1:
	cmpl	%ecx, %r10d
	jge	 .L2
	cmpl	%esi, %r11d
	jge	 .L3
	movslq	%r11d, %rbx
	movl	(%rdi,%rbx,4), %ebx
	movslq	%r10d, %rbp
	movl	(%rdx,%rbp,4), %ebp
	cmpl	%ebp, %ebx
	jle	 .L4
	jmp	 .L5
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movslq	%r10d, %rbx
	movl	(%rdx,%rbx,4), %ebp
.L5:
	addl	$1, %r10d
	movl	%ebp, %ebx
	movl	%ebx, (%r8,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r9
	jne	 .L1
.L0:
	popq	%rbx
	popq	%rbp
	retq