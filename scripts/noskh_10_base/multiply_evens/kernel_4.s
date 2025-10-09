multiply_evens:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	movl	$1, %r10d
	jmp	 .L1
	nop
.L2:
	addq	$2, %r10
	leal	-1(%r10), %eax
	cmpl	%ecx, %eax
	jge	 .L0
.L1:
	movl	-4(%rdi,%r10,4), %r9d
	subl	-4(%rsi,%r10,4), %r9d
	testb	$1, %r9b
	jne	 .L2
	imull	(%rsi), %r9d
	movl	%r9d, (%rdx)
	cmpq	%r8, %r10
	jge	 .L0
	movl	(%rdi,%r10,4), %r9d
	subl	(%rsi,%r10,4), %r9d
	testb	$1, %r9b
	jne	 .L2
	imull	(%rsi), %r9d
	movl	%r9d, (%rdx)
	jmp	 .L2
.L0:
	retq