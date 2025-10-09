str_spn:
	.cfi_startproc
	movb	(%rdi), %r9b
	testb	%r9b, %r9b
	je	 .L0
	movb	(%rsi), %r8b
	testb	%r8b, %r8b
	je	 .L0
	addq	$1, %rsi
	xorl	%eax, %eax
.L4:
	movq	%rsi, %rdx
	movl	%r8d, %ecx
	nopl	(%rax)
.L2:
	cmpb	%r9b, %cl
	je	 .L1
	movzbl	(%rdx), %ecx
	addq	$1, %rdx
	testb	%cl, %cl
	jne	 .L2
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L1:
	addq	$1, %rax
	movb	1(%rdi), %r9b
	addq	$1, %rdi
	testb	%r9b, %r9b
	jne	 .L4
.L3:
	retq
.L0:
	xorl	%eax, %eax
	retq