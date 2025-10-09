str_rchr:
	.cfi_startproc
	movb	(%rdi), %cl
	xorl	%eax, %eax
	testb	%cl, %cl
	je	 .L0
	nopl	(%rax,%rax)
.L1:
	cmpb	%sil, %cl
	cmoveq	%rdi, %rax
	movzbl	1(%rdi), %ecx
	addq	$1, %rdi
	testb	%cl, %cl
	jne	 .L1
.L0:
	retq