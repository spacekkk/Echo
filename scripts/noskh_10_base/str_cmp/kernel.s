str_cmp:
	.cfi_startproc
	movb	(%rdi), %r8b
	testb	%r8b, %r8b
	je	 .L0
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	nopl	(%rax)
.L2:
	movsbl	(%rsi,%rax), %edx
	testl	%edx, %edx
	je	 .L1
	movsbl	%r8b, %ecx
	subl	%edx, %ecx
	testl	%r9d, %r9d
	cmovel	%ecx, %r9d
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