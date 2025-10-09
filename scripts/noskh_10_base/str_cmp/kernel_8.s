str_cmp:
	.cfi_startproc
	movb	(%rdi), %al
	testb	%al, %al
	je	 .L0
	addq	$1, %rdi
	nopw	(%rax,%rax)
.L3:
	movzbl	(%rsi), %ecx
	testb	%cl, %cl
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
.L1:
	movb	(%rsi), %cl
.L2:
	movzbl	%al, %eax
	movzbl	%cl, %ecx
	subl	%ecx, %eax
	retq