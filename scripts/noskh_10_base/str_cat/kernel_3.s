str_cat:
	.cfi_startproc
	movq	%rdi, %rax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L0:
	cmpb	$0, (%rax)
	leaq	1(%rax), %rax
	jne	 .L0
	movq	$-1, %rcx
.L1:
	movzbl	1(%rsi,%rcx), %edx
	movb	%dl, (%rax,%rcx)
	addq	$1, %rcx
	testb	%dl, %dl
	jne	 .L1
	addq	%rcx, %rax
	retq