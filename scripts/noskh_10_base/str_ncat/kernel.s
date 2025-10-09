str_ncat:
	.cfi_startproc
.L0:
	cmpb	$0, (%rdi)
	leaq	1(%rdi), %rdi
	jne	 <str_ncat>
	movb	(%rsi), %al
	movl	$1, %ecx
.L2:
	movb	%al, -2(%rdi,%rcx)
	movzbl	(%rsi,%rcx), %eax
	testb	%al, %al
	je	 .L1
	leaq	1(%rcx), %r8
	cmpl	%edx, %ecx
	movq	%r8, %rcx
	jl	 .L2
.L1:
	retq