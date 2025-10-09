mirror_image:
	.cfi_startproc
	movl	$1, %eax
	testq	%rdx, %rdx
	je	 .L0
	leaq	1(%rdx), %r8
	cmpq	$2, %r8
	jb	 .L0
	shrq	%r8
	cmpq	$2, %r8
	movl	$1, %ecx
	movl	$1, %r9d
	cmovaeq	%r8, %r9
	movl	(%rdi), %r10d
	xorl	%eax, %eax
	cmpl	-4(%rsi,%rdx,4), %r10d
	jne	 .L0
	leaq	(%rsi,%rdx,4), %rax
	addq	$-8, %rax
	nop
.L2:
	movq	%rcx, %rdx
	cmpq	%rcx, %r9
	je	 .L1
	movl	(%rdi,%rdx,4), %r10d
	leaq	1(%rdx), %rcx
	leaq	-4(%rax), %rsi
	cmpl	(%rax), %r10d
	movq	%rsi, %rax
	je	 .L2
.L1:
	xorl	%eax, %eax
	cmpq	%r8, %rdx
	setae	%al
.L0:
	retq