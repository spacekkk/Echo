str_cspn:
	.cfi_startproc
	movb	(%rdi), %r9b
	movq	%rdi, %rax
	testb	%r9b, %r9b
	je	 .L0
	movb	(%rsi), %r8b
	testb	%r8b, %r8b
	je	 .L1
	addq	$1, %rsi
	movq	%rdi, %rax
.L3:
	movq	%rsi, %rdx
	movl	%r8d, %ecx
.L2:
	cmpb	%r9b, %cl
	je	 .L0
	movzbl	(%rdx), %ecx
	addq	$1, %rdx
	testb	%cl, %cl
	jne	 .L2
	movb	1(%rax), %r9b
	addq	$1, %rax
	testb	%r9b, %r9b
	jne	 .L3
	jmp	 .L0
.L1:
	movq	%rdi, %rcx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	leaq	1(%rcx), %rax
	cmpb	$0, 1(%rcx)
	movq	%rax, %rcx
	jne	 .L4
.L0:
	subq	%rdi, %rax
	retq