mem_cmp:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	cmpl	$1, %edx
	je	 .L1
	addl	$1, %edx
	nopl	(%rax)
.L3:
	movzbl	(%rdi), %eax
	movzbl	(%rsi), %ecx
	cmpb	%cl, %al
	jne	 .L2
	addq	$1, %rdi
	addq	$1, %rsi
	addl	$-1, %edx
	cmpl	$2, %edx
	jg	 .L3
.L1:
	movzbl	(%rdi), %eax
	movzbl	(%rsi), %ecx
.L2:
	subl	%ecx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq