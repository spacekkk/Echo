str_cmp:
	.cfi_startproc
	movb	(%rdi), %al
	testb	%al, %al
	je	 .L0
	addq	$1, %rdi
	nopw	(%rax,%rax)
.L3:
	movzbl	(%rsi), %ecx
	testl	%ecx, %ecx
	je	 .L1
	movzbl	%al, %eax
	subl	%ecx, %eax
	jne	 .L2
	addq	$1, %rsi
	movzbl	(%rdi), %eax
	addq	$1, %rdi
	testb	%al, %al
	jne	 .L3
.L0:
	xorl	%eax, %eax
	cmpb	(%rsi), %al
	sbbl	%eax, %eax
.L2:
	retq
.L1:
	movl	$1, %eax
	retq