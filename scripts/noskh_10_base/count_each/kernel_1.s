count_each:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	movl	$3435973837, %r8d
	nopw	(%rax,%rax)
.L1:
	movslq	%edi, %rcx
	movq	%rcx, %rdi
	imulq	%r8, %rdi
	sarq	$35, %rdi
	leal	(%rdi,%rdi,4), %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	cltq
	addl	$1, (%rsi,%rax,4)
	cmpl	$9, %ecx
	jg	 .L1
.L0:
	retq