fact:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jb	 .L0
	movl	%edi, %ecx
	movl	$1, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L1:
	imulq	%rcx, %rax
	addq	$-1, %rcx
	testl	$4294967294, %ecx
	jne	 .L1
.L0:
	retq