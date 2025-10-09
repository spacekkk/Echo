sum_of_positives:
	.cfi_startproc
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$1, %ecx
	jne	 .L1
	movl	(%rsi), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	(%rdx), %ecx
	xorl	%edx, %edx
	cmpl	%ecx, %eax
	cmovgl	%ecx, %edx
	addl	%eax, %edx
	movl	%edx, (%rdi)
	popq	%rbx
	retq
.L1:
	movl	%ecx, %r9d
	andl	$-2, %r9d
	je	 .L2
	xorl	%r10d, %r10d
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	jmp	 .L3
	nopw	(%rax,%rax)
.L6:
	addq	$2, %rax
	cmpl	%eax, %r9d
	jle	 .L4
.L3:
	cltq
	movl	(%rsi,%rax,4), %r11d
	testl	%r11d, %r11d
	jle	 .L5
	movl	(%rdx,%rax,4), %ebx
	cmpl	%ebx, %r11d
	cmovlel	%r10d, %ebx
	addl	%r11d, %ebx
	movslq	%r8d, %r8
	movl	%ebx, (%rdi,%r8,4)
	addl	$1, %r8d
.L5:
	movl	4(%rsi,%rax,4), %r11d
	testl	%r11d, %r11d
	jle	 .L6
	movl	4(%rdx,%rax,4), %ebx
	cmpl	%ebx, %r11d
	cmovlel	%r10d, %ebx
	addl	%r11d, %ebx
	movslq	%r8d, %r8
	movl	%ebx, (%rdi,%r8,4)
	addl	$1, %r8d
	jmp	 .L6
.L2:
	xorl	%r8d, %r8d
	xorl	%eax, %eax
.L4:
	cmpl	%ecx, %eax
	jge	 .L0
	movslq	%eax, %rcx
	movl	(%rsi,%rcx,4), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	(%rdx,%rcx,4), %ecx
	xorl	%edx, %edx
	cmpl	%ecx, %eax
	cmovgl	%ecx, %edx
	addl	%eax, %edx
	movslq	%r8d, %rax
	movl	%edx, (%rdi,%rax,4)
.L0:
	popq	%rbx
	retq