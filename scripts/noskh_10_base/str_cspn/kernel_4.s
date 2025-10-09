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
	addq	$1, %rax
	movb	1(%rdi), %r9b
	addq	$1, %rdi
	testb	%r9b, %r9b
	jne	 .L4
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L5:
	leaq	1(%rcx), %rax
	cmpb	$0, 1(%rdi,%rcx)
	movq	%rax, %rcx
	jne	 .L5
.L2:
	retq