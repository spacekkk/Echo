str_ncpy:
	.cfi_startproc
	movb	(%rsi), %al
	testb	%al, %al
	je	 .L0
	testl	%edx, %edx
	jle	 .L0
	movl	$1, %ecx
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