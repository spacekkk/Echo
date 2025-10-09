eq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	(%rdi), %ecx
	xorl	%eax, %eax
	cmpl	(%rsi), %ecx
	jne	 .L1
	movl	%edx, %r8d
	movl	$1, %eax
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movq	%rax, %rdx
	cmpq	%rax, %r8
	je	 .L2
	movl	(%rdi,%rdx,4), %ecx
	leaq	1(%rdx), %rax
	cmpl	(%rsi,%rdx,4), %ecx
	je	 .L3
.L2:
	xorl	%eax, %eax
	cmpq	%r8, %rdx
	setae	%al
.L1:
	retq
.L0:
	movl	$1, %eax
	retq