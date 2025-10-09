evens:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	xorl	%ecx, %ecx
	movl	$0, %r9d
	cmpl	$1, %edx
	jne	 .L1
.L3:
	cmpl	%edx, %ecx
	jge	 .L0
	movl	%ecx, %eax
	movl	(%rdi,%rax,4), %eax
	testb	$1, %al
	jne	 .L0
	movslq	%r9d, %rcx
	movl	%eax, (%rsi,%rcx,4)
.L0:
	retq
.L1:
	leal	-2(%rdx), %r8d
	xorl	%ecx, %ecx
	xorl	%r9d, %r9d
	jmp	 .L2
.L5:
	addq	$2, %rcx
	cmpq	%r8, %rcx
	ja	 .L3
.L2:
	movl	(%rdi,%rcx,4), %eax
	testb	$1, %al
	je	 .L4
	movl	4(%rdi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L5
	jmp	 .L6
	nopw	(%rax,%rax)
.L4:
	movslq	%r9d, %r10
	addl	$1, %r9d
	movl	%eax, (%rsi,%r10,4)
	movl	4(%rdi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L5
.L6:
	movslq	%r9d, %r10
	addl	$1, %r9d
	movl	%eax, (%rsi,%r10,4)
	jmp	 .L5