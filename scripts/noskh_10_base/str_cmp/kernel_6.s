str_cmp:
	.cfi_startproc
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L1:
	movzbl	(%rdi,%rax), %edx
	movzbl	(%rsi,%rax), %ecx
	testb	%dl, %dl
	je	 .L0
	addq	$1, %rax
	cmpb	%cl, %dl
	je	 .L1
	setae	%al
	movzbl	%al, %eax
	addl	%eax, %eax
	addl	$-1, %eax
	retq
.L0:
	negb	%cl
	sbbl	%eax, %eax
	retq