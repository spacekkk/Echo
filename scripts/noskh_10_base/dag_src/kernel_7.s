dag_src:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	xorl	%r8d, %r8d
	jmp	 .L1
	nopw	(%rax,%rax)
.L3:
	cmpq	%rsi, %rcx
	setb	%cl
.L2:
	xorb	$1, %cl
	movzbl	%cl, %eax
	movl	%eax, (%rdx,%r8,4)
	addq	$1, %r8
	cmpq	%rsi, %r8
	je	 .L0
.L1:
	movb	$1, %cl
	cmpl	$0, (%rdi)
	jne	 .L2
	movl	$1, %eax
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movq	%rax, %rcx
	cmpq	%rax, %rsi
	je	 .L3
	leaq	1(%rcx), %rax
	cmpl	$0, (%rdi,%rcx,4)
	je	 .L4
	jmp	 .L3
.L0:
	testq	%rsi, %rsi
	setne	%al
	retq