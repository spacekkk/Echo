str_ncat:
	.cfi_startproc
.L0:
	movq	%rdi, %rax
	addq	$1, %rdi
	cmpb	$0, (%rax)
	jne	 <str_ncat>
	movb	(%rsi), %cl
	testb	%cl, %cl
	je	 .L1
	testl	%edx, %edx
	jle	 .L1
	movq	$-1, %rax
	nopl	(%rax)
.L3:
	movb	%cl, (%rdi,%rax)
	movzbl	2(%rsi,%rax), %ecx
	addq	$1, %rax
	testb	%cl, %cl
	je	 .L2
	leal	-1(%rdx), %r8d
	cmpl	$1, %edx
	movl	%r8d, %edx
	ja	 .L3
.L2:
	addq	%rax, %rdi
	movq	%rdi, %rax
.L1:
	movb	$0, (%rax)
	retq