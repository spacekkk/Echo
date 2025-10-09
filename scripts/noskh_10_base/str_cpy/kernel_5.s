str_cpy:
	.cfi_startproc
	movb	(%rsi), %al
	movb	%al, (%rdi)
	testb	%al, %al
	je	 .L0
	movl	$1, %eax
	nopl	(%rax)
.L1:
	movzbl	(%rsi,%rax), %ecx
	movb	%cl, (%rdi,%rax)
	addq	$1, %rax
	testb	%cl, %cl
	jne	 .L1
.L0:
	retq