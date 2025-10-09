str_ncpy:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	testl	%edx, %edx
	jle	 .L0
	movb	(%rsi), %al
	testb	%al, %al
	je	 .L0
	movl	$1, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L1:
	movb	%al, -1(%rdi,%rcx)
	movzbl	(%rsi,%rcx), %eax
	testb	%al, %al
	je	 .L0
	leaq	1(%rcx), %r8
	cmpl	%edx, %ecx
	movq	%r8, %rcx
	jl	 .L1
.L0:
	retq