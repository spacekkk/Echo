str_spn:
	.cfi_startproc
	movb	(%rdi), %r10b
	xorl	%eax, %eax
	testb	%r10b, %r10b
	je	 .L0
	movb	(%rsi), %r8b
	testb	%r8b, %r8b
	je	 .L0
	addq	$1, %rsi
	xorl	%eax, %eax
	movl	$1, %r9d
	nop
.L2:
	xorl	%ecx, %ecx
	movq	%rsi, %rdx
	movl	%r8d, %r11d
	nopl	(%rax,%rax)
.L1:
	cmpb	%r11b, %r10b
	movzbl	%cl, %ecx
	cmovel	%r9d, %ecx
	movzbl	(%rdx), %r11d
	addq	$1, %rdx
	testb	%r11b, %r11b
	jne	 .L1
	testb	$1, %cl
	je	 .L0
	addl	$1, %eax
	movb	1(%rdi), %r10b
	addq	$1, %rdi
	testb	%r10b, %r10b
	jne	 .L2
.L0:
	retq