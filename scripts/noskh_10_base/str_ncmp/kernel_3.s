str_ncmp:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	nopw	(%rax,%rax)
.L2:
	movzbl	(%rdi,%rax), %r10d
	testl	%r10d, %r10d
	je	 .L1
	movzbl	(%rsi,%rax), %r9d
	testb	%r9b, %r9b
	je	 .L1
	testl	%r8d, %r8d
	jne	 .L1
	movzbl	%r9b, %ecx
	subl	%ecx, %r10d
	addq	$1, %rax
	movl	%r10d, %r8d
	cmpq	%rax, %rdx
	jne	 .L2
.L1:
	movl	$1, %eax
	testl	%r8d, %r8d
	jle	 .L3
	retq
.L0:
	xorl	%eax, %eax
	retq
.L3:
	sarl	$31, %r8d
	movl	%r8d, %eax
	retq