str_ncpy:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	addl	$1, %edx
	xorl	%eax, %eax
	nopl	(%rax)
.L1:
	movzbl	(%rsi,%rax), %ecx
	testb	%cl, %cl
	je	 .L0
	movb	%cl, (%rdi,%rax)
	addl	$-1, %edx
	addq	$1, %rax
	cmpl	$1, %edx
	jg	 .L1
.L0:
	retq