str_ncmp:
	.cfi_startproc
	movb	(%rdi), %r9b
	testb	%r9b, %r9b
	je	 .L0
	testl	%edx, %edx
	jle	 .L1
	movb	(%rsi), %r10b
	testb	%r10b, %r10b
	je	 .L2
	movl	%edx, %r8d
	xorl	%ecx, %ecx
	movl	$1, %edx
	nop
.L4:
	movl	%ecx, %eax
	movzbl	%r10b, %r10d
	movzbl	%r9b, %r9d
	movl	%r9d, %ecx
	subl	%r10d, %ecx
	testl	%eax, %eax
	cmovnel	%eax, %ecx
	cmpb	%r10b, %r9b
	cmovel	%eax, %ecx
	cmpl	%edx, %r8d
	je	 .L3
	movzbl	(%rdi,%rdx), %r9d
	testb	%r9b, %r9b
	je	 .L3
	movzbl	(%rsi,%rdx), %r10d
	addq	$1, %rdx
	testb	%r10b, %r10b
	jne	 .L4
	jmp	 .L3
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%ecx, %ecx
	jmp	 .L5
.L2:
	xorl	%ecx, %ecx
.L3:
	movl	$1, %eax
	testl	%ecx, %ecx
	jle	 .L5
	retq
.L5:
	negl	%ecx
	sbbl	%eax, %eax
	retq