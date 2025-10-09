str_cspn:
	.cfi_startproc
	movb	(%rdi), %r9b
	testb	%r9b, %r9b
	je	 .L0
	movb	(%rsi), %r8b
	testb	%r8b, %r8b
	je	 .L1
	addq	$1, %rsi
	xorl	%eax, %eax
.L4:
	movq	%rsi, %rdx
	movl	%r8d, %ecx
	nopl	(%rax)
.L3:
	cmpb	%cl, %r9b
	je	 .L2
	movzbl	(%rdx), %ecx
	addq	$1, %rdx
	testb	%cl, %cl
	jne	 .L3
	addl	$1, %eax
	movb	1(%rdi), %r9b
	addq	$1, %rdi
	testb	%r9b, %r9b
	jne	 .L4
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L5:
	cmpb	$0, 1(%rdi,%rax)
	leaq	1(%rax), %rax
	jne	 .L5
.L2:
	retq