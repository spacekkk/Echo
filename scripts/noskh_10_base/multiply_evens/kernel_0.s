multiply_evens:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$1, %ecx
	jne	 .L1
	movl	(%rdi), %eax
	movl	(%rsi), %ecx
	subl	%ecx, %eax
	testb	$1, %al
	jne	 .L0
	imull	%ecx, %eax
	jmp	 .L2
.L1:
	movl	%ecx, %r8d
	andl	$-2, %r8d
	je	 .L3
	movl	%r8d, %r9d
	xorl	%r10d, %r10d
	jmp	 .L4
	nopl	(%rax)
.L5:
	imull	(%rsi), %eax
	movl	%eax, (%rdx)
.L6:
	addq	$2, %r10
	cmpq	%r9, %r10
	jae	 .L3
.L4:
	movl	(%rdi,%r10,4), %eax
	subl	(%rsi,%r10,4), %eax
	testb	$1, %al
	je	 .L5
	movl	4(%rdi,%r10,4), %eax
	subl	4(%rsi,%r10,4), %eax
	testb	$1, %al
	je	 .L5
	jmp	 .L6
.L3:
	cmpl	%ecx, %r8d
	je	 .L0
	addl	$-1, %ecx
	movl	(%rdi,%rcx,4), %eax
	subl	(%rsi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L0
	imull	(%rsi), %eax
.L2:
	movl	%eax, (%rdx)
.L0:
	retq