str_ncpy:
	.cfi_startproc
	movb	(%rsi), %al
	testb	%al, %al
	je	 .L0
	testl	%edx, %edx
	jle	 .L0
	xorl	%ecx, %ecx
	nopl	(%rax)
.L1:
	movb	%al, (%rdi,%rcx)
	movzbl	1(%rsi,%rcx), %eax
	testb	%al, %al
	je	 .L0
	leal	-1(%rdx), %r8d
	addq	$1, %rcx
	cmpl	$1, %edx
	movl	%r8d, %edx
	ja	 .L1
.L0:
	retq