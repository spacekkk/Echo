member:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	addq	$-1, %r8
	xorl	%esi, %esi
	nopl	(%rax)
.L2:
	cmpl	%edx, (%rdi,%rsi,4)
	sete	%al
	je	 .L1
	leaq	1(%rsi), %rcx
	cmpq	%rsi, %r8
	movq	%rcx, %rsi
	jne	 .L2
.L1:
	retq
.L0:
	xorl	%eax, %eax
	retq