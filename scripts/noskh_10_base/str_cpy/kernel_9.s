str_cpy:
	.cfi_startproc
	movb	(%rsi), %al
	testb	%al, %al
	je	 .L0
	addq	$1, %rsi
	nopw	(%rax,%rax)
.L1:
	movb	%al, (%rdi)
	addq	$1, %rdi
	movzbl	(%rsi), %eax
	addq	$1, %rsi
	testb	%al, %al
	jne	 .L1
.L0:
	movb	$0, (%rdi)
	retq