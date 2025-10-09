str_cmp:
	.cfi_startproc
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movzbl	(%rdi,%rcx), %eax
	testl	%eax, %eax
	je	 .L0
	movzbl	(%rsi,%rcx), %edx
	testl	%edx, %edx
	je	 .L1
	addq	$1, %rcx
	cmpb	%dl, %al
	je	 .L2
.L1:
	subl	%edx, %eax
	retq
.L0:
	movsbl	(%rsi,%rcx), %eax
	negl	%eax
	retq