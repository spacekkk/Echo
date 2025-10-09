str_ncpy:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %eax
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L1:
	movzbl	(%rsi,%rcx), %edx
	testb	%dl, %dl
	je	 .L0
	movb	%dl, (%rdi,%rcx)
	addq	$1, %rcx
	cmpq	%rcx, %rax
	jne	 .L1
.L0:
	retq