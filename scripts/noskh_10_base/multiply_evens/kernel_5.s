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
	andl	$-2, %ecx
	je	 .L3
	movl	%ecx, %r8d
	xorl	%ecx, %ecx
	nop
.L5:
	movl	(%rsi,%rcx,4), %eax
	subl	(%rdx,%rcx,4), %eax
	testb	$1, %al
	je	 .L4
	addq	$2, %rcx
	cmpq	%r8, %rcx
	jb	 .L5
	jmp	 .L6
.L3:
	xorl	%r8d, %r8d
.L6:
	movl	(%rsi,%r8,4), %eax
	subl	(%rdx,%r8,4), %eax
	testb	$1, %al
	jne	 .L0
	jmp	 .L7
.L4:
	movl	(%rdx), %eax
	imull	%eax, %eax
	movl	%eax, (%rdi)
	movl	4(%rsi,%rcx,4), %eax
	subl	4(%rdx,%rcx,4), %eax
	testb	$1, %al
	jne	 .L0
.L7:
	movl	(%rdx), %eax
.L2:
	imull	%eax, %eax
	movl	%eax, (%rdi)
	retq