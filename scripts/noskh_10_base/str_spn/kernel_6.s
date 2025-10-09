str_spn:
	.cfi_startproc
	movb	(%rdi), %r9b
	movq	%rdi, %rax
	testb	%r9b, %r9b
	je	 .L0
	movb	(%rsi), %r8b
	movq	%rdi, %rax
	testb	%r8b, %r8b
	je	 .L0
	addq	$1, %rsi
	movq	%rdi, %rax
.L3:
	movq	%rsi, %rdx
	movl	%r8d, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	cmpb	%cl, %r9b
	je	 .L1
	movzbl	(%rdx), %ecx
	addq	$1, %rdx
	testb	%cl, %cl
	jne	 .L2
	jmp	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L1:
	movb	1(%rax), %r9b
	addq	$1, %rax
	testb	%r9b, %r9b
	jne	 .L3
.L0:
	subq	%rdi, %rax
	retq