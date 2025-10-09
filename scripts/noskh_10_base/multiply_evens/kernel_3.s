multiply_evens:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	andl	$-2, %r8d
	je	 .L1
	movl	%r8d, %r9d
	xorl	%eax, %eax
	jmp	 .L2
	nopl	(%rax,%rax)
.L4:
	addq	$2, %rax
	cmpq	%r9, %rax
	jae	 .L1
.L2:
	movl	(%rsi,%rax,4), %r10d
	subl	(%rdx,%rax,4), %r10d
	testb	$1, %r10b
	je	 .L3
	movl	4(%rsi,%rax,4), %r10d
	subl	4(%rdx,%rax,4), %r10d
	testb	$1, %r10b
	jne	 .L4
	jmp	 .L5
	nopl	(%rax)
.L3:
	imull	(%rdx), %r10d
	movl	%r10d, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %r10d
	subl	4(%rdx,%rax,4), %r10d
	testb	$1, %r10b
	jne	 .L4
.L5:
	imull	(%rdx), %r10d
	movl	%r10d, 4(%rdi,%rax,4)
	jmp	 .L4
.L1:
	cmpl	%ecx, %r8d
	jge	 .L0
	addl	$-1, %ecx
	movl	(%rsi,%rcx,4), %eax
	subl	(%rdx,%rcx,4), %eax
	testb	$1, %al
	jne	 .L0
	imull	(%rdx), %eax
	movl	%eax, (%rdi,%rcx,4)
.L0:
	retq