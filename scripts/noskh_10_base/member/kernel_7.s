member:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	movl	$1, %eax
	cmpl	%edx, (%rdi)
	je	 .L1
	movl	$1, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movq	%rax, %rcx
	cmpq	%rax, %rsi
	je	 .L2
	leaq	1(%rcx), %rax
	cmpl	%edx, (%rdi,%rcx,4)
	jne	 .L3
.L2:
	xorl	%eax, %eax
	cmpq	%rsi, %rcx
	setb	%al
.L1:
	retq
.L0:
	xorl	%eax, %eax
	retq