multiply_evens:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$1, %ecx
	jne	 .L1
	movl	(%rsi), %ecx
	movl	(%rdx), %eax
	subl	%eax, %ecx
	testb	$1, %cl
	je	 .L2
.L0:
	retq
.L1:
	leal	-1(%rcx), %r8d
	xorl	%r9d, %r9d
	nopl	(%rax)
.L5:
	movl	(%rsi,%r9,4), %r10d
	subl	(%rdx,%r9,4), %r10d
	movl	%r10d, %eax
	shrl	$31, %eax
	addl	%r10d, %eax
	andl	$-2, %eax
	subl	%eax, %r10d
	cmpl	$1, %r10d
	je	 .L3
	movl	4(%rsi,%r9,4), %eax
	subl	4(%rdx,%r9,4), %eax
	testb	$1, %al
	je	 .L4
	addq	$2, %r9
	cmpl	%r9d, %r8d
	jg	 .L5
	cmpl	%ecx, %r9d
	jge	 .L0
	andl	$-2, %r9d
	shlq	$2, %r9
	movl	(%rsi,%r9), %eax
	subl	(%rdx,%r9), %eax
	testb	$1, %al
	jne	 .L0
	jmp	 .L4
.L3:
	movl	%r9d, %eax
	shlq	$2, %rax
	orq	$4, %rax
	movl	(%rsi,%rax), %ecx
	subl	(%rdx,%rax), %ecx
	testb	$1, %cl
	jne	 .L0
.L4:
	movl	(%rdx), %eax
.L2:
	imull	%eax, %eax
	movl	%eax, (%rdi)
	retq