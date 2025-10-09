str_ncmp:
	.cfi_startproc
	movb	(%rdi), %r9b
	xorl	%eax, %eax
	testb	%r9b, %r9b
	je	 .L0
	testl	%edx, %edx
	jle	 .L0
	movb	(%rsi), %r8b
	cmpb	%r8b, %r9b
	jne	 .L1
	movl	$1, %ecx
	nopl	(%rax,%rax)
.L2:
	cmpl	$2, %edx
	jl	 .L0
	movzbl	(%rdi,%rcx), %r9d
	movzbl	(%rsi,%rcx), %r8d
	cmpb	%r8b, %r9b
	jne	 .L1
	addl	$-1, %edx
	addq	$1, %rcx
	testb	%r9b, %r9b
	jne	 .L2
.L1:
	movzbl	%r9b, %eax
	movzbl	%r8b, %ecx
	subl	%ecx, %eax
.L0:
	retq