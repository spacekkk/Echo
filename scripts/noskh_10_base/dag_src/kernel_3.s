example_func:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L2:
	cmpl	$0, (%rdi,%rcx,4)
	jne	 .L1
	addq	$1, %rcx
	cmpq	%rcx, %rax
	jne	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	$1, %eax
	retq