str_cmp:
	.cfi_startproc
	movb	(%rdi), %al
	testb	%al, %al
	je	 .L0
	addq	$1, %rdi
	nopw	(%rax,%rax)
.L3:
	movsbl	(%rsi), %ecx
	testl	%ecx, %ecx
	je	 .L1
	cmpb	%cl, %al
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
	retq
.L1:
	movl	$1, %eax
	retq
.L2:
	movsbl	%al, %eax
	subl	%ecx, %eax
	retq