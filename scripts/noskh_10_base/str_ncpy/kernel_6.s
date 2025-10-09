str_ncpy:
	.cfi_startproc
	movq	%rdi, %rax
	movb	(%rsi), %cl
	testb	%cl, %cl
	je	 .L0
	testl	%edx, %edx
	jle	 .L0
	addq	$1, %rsi
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L1:
	movb	%cl, (%rax)
	addq	$1, %rax
	movzbl	(%rsi), %ecx
	testb	%cl, %cl
	je	 .L0
	leal	-1(%rdx), %edi
	addq	$1, %rsi
	cmpl	$1, %edx
	movl	%edi, %edx
	ja	 .L1
.L0:
	retq