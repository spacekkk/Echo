str_ncpy:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movb	(%rsi), %al
	testb	%al, %al
	je	 .L0
	movl	%edx, %r8d
	movl	$1, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L1:
	movb	%al, -1(%rdi,%rdx)
	movzbl	(%rsi,%rdx), %eax
	testb	%al, %al
	je	 .L0
	leaq	1(%rdx), %rcx
	cmpq	%r8, %rdx
	movq	%rcx, %rdx
	jb	 .L1
.L0:
	retq