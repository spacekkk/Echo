str_cat:
	.cfi_startproc
.L0:
	cmpb	$0, (%rdi)
	leaq	1(%rdi), %rdi
	jne	 <str_cat>
	movb	(%rsi), %al
	movq	$-1, %rcx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L1:
	movb	%al, (%rdi,%rcx)
	movzbl	2(%rsi,%rcx), %eax
	addq	$1, %rcx
	testb	%al, %al
	jne	 .L1
	leaq	(%rdi,%rcx), %rax
	movb	$0, (%rdi,%rcx)
	retq