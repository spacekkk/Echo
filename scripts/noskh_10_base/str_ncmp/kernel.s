str_ncmp:
	.cfi_startproc
	movb	(%rdi), %r8b
	testb	%r8b, %r8b
	je	 .L0
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	nopl	(%rax)
.L2:
	movsbl	(%rsi,%rax), %ecx
	testl	%ecx, %ecx
	je	 .L1
	cmpl	%edx, %eax
	jge	 .L1
	movsbl	%r8b, %r8d
	subl	%ecx, %r8d
	testl	%r9d, %r9d
	cmovel	%r8d, %r9d
	movzbl	1(%rdi,%rax), %r8d
	addq	$1, %rax
	testb	%r8b, %r8b
	jne	 .L2
.L1:
	xorl	%edx, %edx
	movl	$1, %eax
	testl	%r9d, %r9d
	setne	%cl
	jle	 .L3
	retq
.L0:
	xorl	%eax, %eax
	retq
.L3:
	movb	%cl, %dl
	negl	%edx
	movl	%edx, %eax
	retq