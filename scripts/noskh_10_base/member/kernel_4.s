member:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	addq	$-1, %rsi
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L2:
	cmpl	%edx, (%rdi,%rcx,4)
	sete	%al
	je	 .L1
	leaq	1(%rcx), %r8
	cmpq	%rcx, %rsi
	movq	%r8, %rcx
	jne	 .L2
.L1:
	retq
.L0:
	xorl	%eax, %eax
	retq