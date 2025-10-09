str_cat:
	.cfi_startproc
.L0:
	cmpb	$0, (%rdi)
	leaq	1(%rdi), %rdi
	jne	 <str_cat>
	movb	(%rsi), %cl
	xorl	%eax, %eax
	nopl	(%rax)
.L1:
	movb	%cl, -1(%rdi,%rax)
	movzbl	1(%rsi,%rax), %ecx
	addq	$1, %rax
	testb	%cl, %cl
	jne	 .L1
	retq