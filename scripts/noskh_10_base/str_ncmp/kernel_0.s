str_ncmp:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	xorl	%edx, %edx
	nopl	(%rax)
.L2:
	movzbl	(%rdi,%rdx), %eax
	movzbl	(%rsi,%rdx), %ecx
	testl	%eax, %eax
	je	 .L1
	cmpb	%cl, %al
	jne	 .L1
	addq	$1, %rdx
	cmpq	%rdx, %r8
	jne	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movzbl	%cl, %ecx
	subl	%ecx, %eax
	retq