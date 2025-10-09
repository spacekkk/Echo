str_cat:
	.cfi_startproc
.L0:
	cmpb	$0, (%rdi)
	leaq	1(%rdi), %rdi
	jne	 <str_cat>
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L1:
	movzbl	(%rsi,%rax), %ecx
	movb	%cl, -1(%rdi,%rax)
	addq	$1, %rax
	testb	%cl, %cl
	jne	 .L1
	retq