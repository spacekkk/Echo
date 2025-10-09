str_chr:
	.cfi_startproc
	movb	(%rdi), %cl
	testb	%cl, %cl
	je	 .L0
	movq	%rdi, %rax
	nopl	(%rax)
.L2:
	cmpb	%sil, %cl
	je	 .L1
	movzbl	1(%rax), %ecx
	addq	$1, %rax
	testb	%cl, %cl
	jne	 .L2
.L0:
	xorl	%eax, %eax
.L1:
	retq