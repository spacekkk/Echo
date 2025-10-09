str_cat:
	.cfi_startproc
.L0:
	cmpb	$0, (%rdi)
	leaq	1(%rdi), %rdi
	jne	 <str_cat>
	movb	(%rsi), %al
	movb	%al, -1(%rdi)
	testb	%al, %al
	je	 .L1
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L2:
	movzbl	1(%rsi,%rax), %ecx
	movb	%cl, (%rdi,%rax)
	addq	$1, %rax
	testb	%cl, %cl
	jne	 .L2
.L1:
	retq