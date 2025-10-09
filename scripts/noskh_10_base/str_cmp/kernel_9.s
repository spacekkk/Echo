str_cmp:
	.cfi_startproc
	movb	(%rdi), %r8b
	testb	%r8b, %r8b
	je	 .L0
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	nopl	(%rax)
.L2:
	movzbl	(%rsi,%rax), %edx
	testl	%edx, %edx
	je	 .L1
	movzbl	%r8b, %ecx
	subl	%edx, %ecx
	testl	%r9d, %r9d
	cmovel	%ecx, %r9d
	movzbl	1(%rdi,%rax), %r8d
	addq	$1, %rax
	testb	%r8b, %r8b
	jne	 .L2
	testl	%r9d, %r9d
	je	 .L0
.L1:
	movl	%r9d, %eax
	negl	%eax
	cmovnsl	%r9d, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq