str_ncat:
	.cfi_startproc
	movq	%rdi, %rax
	movl	%edx, %edi
	addq	$-1, %rax
	nopl	(%rax)
.L0:
	cmpb	$0, 1(%rax)
	leaq	1(%rax), %rax
	jne	 .L0
	testl	%edx, %edx
	jle	 .L1
	xorl	%edx, %edx
.L3:
	movzbl	(%rsi,%rdx), %ecx
	testb	%cl, %cl
	je	 .L2
	movb	%cl, (%rax,%rdx)
	addq	$1, %rdx
	cmpq	%rdx, %rdi
	jne	 .L3
	movl	%edi, %edx
.L2:
	movl	%edx, %ecx
	movb	$0, (%rax,%rcx)
	retq
.L1:
	xorl	%edx, %edx
	movl	%edx, %ecx
	movb	$0, (%rax,%rcx)
	retq