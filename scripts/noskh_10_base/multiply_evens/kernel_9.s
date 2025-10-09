multiply_evens:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %eax
	andl	$-2, %eax
	je	 .L1
	movl	%eax, %r8d
	xorl	%r9d, %r9d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	addq	$2, %r9
	cmpq	%r8, %r9
	jae	 .L3
.L2:
	movl	(%rsi,%r9,4), %eax
	subl	(%rdx,%r9,4), %eax
	testb	$1, %al
	jne	 .L4
	imull	(%rdx), %eax
	movl	%eax, (%rdi)
	movl	4(%rsi,%r9,4), %eax
	subl	4(%rdx,%r9,4), %eax
	testb	$1, %al
	jne	 .L4
	imull	(%rdx), %eax
	movl	%eax, (%rdi)
	jmp	 .L4
.L1:
	xorl	%r9d, %r9d
.L3:
	testb	$1, %cl
	je	 .L0
	movl	(%rsi,%r9,4), %eax
	subl	(%rdx,%r9,4), %eax
	testb	$1, %al
	jne	 .L0
	imull	(%rdx), %eax
	movl	%eax, (%rdi)
.L0:
	retq