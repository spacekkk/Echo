binary_digits:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$4, %edi
	jb	 .L0
	movl	$1, %eax
	movl	%edi, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L1:
	addl	$1, %eax
	shrl	%ecx
	cmpl	$7, %edi
	movl	%ecx, %edi
	ja	 .L1
.L0:
	retq