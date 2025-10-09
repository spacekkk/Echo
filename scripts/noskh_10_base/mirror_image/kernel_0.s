mirror_image:
	.cfi_startproc
	movl	$1, %eax
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r8
	shrq	%r8
	movl	%edx, %r9d
	andl	$1, %r9d
	addq	%r8, %r9
	je	 .L0
	movl	(%rdi), %r8d
	xorl	%eax, %eax
	cmpl	-4(%rsi,%rdx,4), %r8d
	jne	 .L0
	leaq	(%rsi,%rdx,4), %rax
	addq	$-8, %rax
	movl	$1, %esi
nopw	%cs:(%rax,%rax)
	nop
.L2:
	movq	%rsi, %rdx
	cmpq	%rsi, %r9
	je	 .L1
	movl	(%rdi,%rdx,4), %r8d
	leaq	1(%rdx), %rsi
	leaq	-4(%rax), %rcx
	cmpl	(%rax), %r8d
	movq	%rcx, %rax
	je	 .L2
.L1:
	xorl	%eax, %eax
	cmpq	%r9, %rdx
	setae	%al
.L0:
	retq