evens:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	cmpl	$1, %edx
	jne	 .L1
	movl	(%rdi), %eax
	testb	$1, %al
	jne	 .L0
	movl	%eax, (%rsi)
.L0:
	retq
.L1:
	leal	-1(%rdx), %r8d
	xorl	%ecx, %ecx
	xorl	%r9d, %r9d
	jmp	 .L2
	nopl	(%rax)
.L5:
	addq	$2, %rcx
	cmpq	%r8, %rcx
	jae	 .L3
.L2:
	movl	(%rdi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L4
	movslq	%r9d, %r10
	addl	$1, %r9d
	movl	%eax, (%rsi,%r10,4)
	movl	4(%rdi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L5
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movl	4(%rdi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L5
.L6:
	movslq	%r9d, %r10
	addl	$1, %r9d
	movl	%eax, (%rsi,%r10,4)
	jmp	 .L5
.L3:
	testb	$1, %dl
	je	 .L0
	movslq	%r8d, %rax
	movl	(%rdi,%rax,4), %eax
	testb	$1, %al
	jne	 .L0
	movslq	%r9d, %rcx
	movl	%eax, (%rsi,%rcx,4)
	retq