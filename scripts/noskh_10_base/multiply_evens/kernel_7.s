multiply_evens:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$1, %ecx
	jne	 .L1
	movl	(%rsi), %eax
	movl	(%rdx), %ecx
	subl	%ecx, %eax
	testb	$1, %al
	jne	 .L0
	imull	%ecx, %eax
	jmp	 .L2
.L1:
	andl	$-2, %ecx
	xorl	%r8d, %r8d
	jmp	 .L3
	nopl	(%rax,%rax)
.L5:
	imull	(%rdx), %eax
	movl	%eax, (%rdi)
.L7:
	addl	$2, %r8d
.L3:
	movslq	%r8d, %r9
	movl	(%rsi,%r9,4), %eax
	subl	(%rdx,%r9,4), %eax
	testb	$1, %al
	je	 .L4
	movl	4(%rsi,%r9,4), %eax
	subl	4(%rdx,%r9,4), %eax
	testb	$1, %al
	je	 .L5
	addl	$2, %r8d
	cmpl	%ecx, %r8d
	jne	 .L3
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	imull	(%rdx), %eax
	movl	%eax, (%rdi)
	movl	4(%rsi,%r9,4), %eax
	subl	4(%rdx,%r9,4), %eax
	testb	$1, %al
	je	 .L5
	jmp	 .L7
.L6:
	movslq	%ecx, %rcx
	movl	(%rsi,%rcx,4), %eax
	subl	(%rdx,%rcx,4), %eax
	testb	$1, %al
	jne	 .L0
	imull	(%rdx), %eax
.L2:
	movl	%eax, (%rdi)
.L0:
	retq