multiply_evens:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$1, %ecx
	jne	 .L1
.L3:
	cmpl	%ecx, %eax
	jge	 .L0
	movl	%eax, %ecx
	movl	(%rdi,%rcx,4), %eax
	subl	(%rsi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L0
	imull	(%rsi), %eax
	movl	%eax, (%rdx)
.L0:
	retq
.L1:
	leal	-2(%rcx), %r8d
	xorl	%eax, %eax
	jmp	 .L2
	nopl	(%rax)
.L5:
	addq	$2, %rax
	cmpq	%r8, %rax
	ja	 .L3
.L2:
	movl	(%rdi,%rax,4), %r10d
	subl	(%rsi,%rax,4), %r10d
	movl	4(%rdi,%rax,4), %r9d
	subl	4(%rsi,%rax,4), %r9d
	testb	$1, %r10b
	je	 .L4
	testb	$1, %r9b
	jne	 .L5
	jmp	 .L6
	nopl	(%rax)
.L4:
	imull	(%rsi), %r10d
	movl	%r10d, (%rdx)
	testb	$1, %r9b
	jne	 .L5
.L6:
	imull	(%rsi), %r9d
	movl	%r9d, (%rdx)
	jmp	 .L5