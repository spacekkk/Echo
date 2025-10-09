str_ncmp:
	.cfi_startproc
	movl	%edx, %r8d
	xorl	%eax, %eax
	xorl	%edx, %edx
	nopw	(%rax,%rax)
.L2:
	cmpl	%edx, %r8d
	je	 .L0
	movzbl	(%rdi,%rdx), %ecx
	movzbl	(%rsi,%rdx), %r9d
	testl	%ecx, %ecx
	je	 .L1
	addq	$1, %rdx
	cmpb	%r9b, %cl
	je	 .L2
.L1:
	movzbl	%r9b, %eax
	subl	%eax, %ecx
	movl	%ecx, %eax
.L0:
	retq