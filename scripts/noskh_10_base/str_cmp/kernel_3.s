str_cmp:
	.cfi_startproc
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L1:
	movzbl	(%rdi,%rdx), %eax
	movzbl	(%rsi,%rdx), %ecx
	testl	%eax, %eax
	je	 .L0
	addq	$1, %rdx
	cmpb	%cl, %al
	je	 .L1
	subl	%ecx, %eax
	retq
.L0:
	xorl	%eax, %eax
	subl	%ecx, %eax
	retq