diveq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$1, %edx
	je	 .L1
	movl	%r8d, %eax
	andl	$-2, %eax
	je	 .L2
	movl	%eax, %r10d
	xorl	%ecx, %ecx
	nopl	(%rax)
.L3:
	movl	(%rdi,%rcx,4), %eax
	movl	4(%rdi,%rcx,4), %r9d
	cltd
	idivl	(%rsi,%rcx,4)
	movl	%eax, (%rdi,%rcx,4)
	movl	%r9d, %eax
	cltd
	idivl	4(%rsi,%rcx,4)
	movl	%eax, 4(%rdi,%rcx,4)
	addq	$2, %rcx
	cmpq	%r10, %rcx
	jb	 .L3
	testb	$1, %r8b
	jne	 .L4
.L0:
	retq
.L2:
	xorl	%ecx, %ecx
	testb	$1, %r8b
	je	 .L0
.L4:
	leaq	(%rsi,%rcx,4), %rsi
	leaq	(%rdi,%rcx,4), %rdi
.L1:
	movl	(%rdi), %eax
	cltd
	idivl	(%rsi)
	movl	%eax, (%rdi)
	retq