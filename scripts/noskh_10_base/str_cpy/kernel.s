str_cpy:
	.cfi_startproc
	movb	(%rsi), %al
	testb	%al, %al
	je	 .L0
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L1:
	movb	%al, (%rdi,%rcx)
	movzbl	1(%rsi,%rcx), %eax
	addq	$1, %rcx
	testb	%al, %al
	jne	 .L1
.L0:
	retq