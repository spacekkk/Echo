sum_of_positives:
	.cfi_startproc
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	xorl	%r8d, %r8d
	movl	$0, %eax
	cmpl	$1, %ecx
	jne	 .L1
.L3:
	cmpl	%ecx, %eax
	jge	 .L0
	movl	%eax, %ecx
	movl	(%rdi,%rcx,4), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	(%rsi,%rcx,4), %ecx
	xorl	%esi, %esi
	cmpl	%ecx, %eax
	cmovgl	%ecx, %esi
	addl	%eax, %esi
	movslq	%r8d, %rax
	movl	%esi, (%rdx,%rax,4)
.L0:
	popq	%rbx
	retq
.L1:
	leal	-1(%rcx), %r9d
	xorl	%r10d, %r10d
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L5:
	addq	$2, %rax
	cmpq	%r9, %rax
	jae	 .L3
.L2:
	movl	(%rdi,%rax,4), %r11d
	testl	%r11d, %r11d
	jle	 .L4
	movl	(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r11d
	cmovlel	%r10d, %ebx
	addl	%r11d, %ebx
	movslq	%r8d, %r11
	addl	$1, %r8d
	movl	%ebx, (%rdx,%r11,4)
.L4:
	movl	4(%rdi,%rax,4), %r11d
	testl	%r11d, %r11d
	jle	 .L5
	movl	4(%rsi,%rax,4), %ebx
	cmpl	%ebx, %r11d
	cmovlel	%r10d, %ebx
	addl	%r11d, %ebx
	movslq	%r8d, %r11
	addl	$1, %r8d
	movl	%ebx, (%rdx,%r11,4)
	jmp	 .L5