search:
	.cfi_startproc
	movl	$4294967295, %eax
	testl	%edx, %edx
	jle	 .L0
	cmpl	$1, %edx
	jne	 .L1
	xorl	%eax, %eax
	cmpl	%esi, (%rdi)
	setne	%al
	negl	%eax
	retq
.L1:
	movl	%edx, %r8d
	xorl	%r9d, %r9d
	jmp	 .L2
.L4:
	addq	$2, %r9
	cmpl	%edx, %r9d
	jge	 .L0
.L2:
	cmpl	%esi, (%rdi,%r9,4)
	je	 .L3
	leaq	1(%r9), %rcx
	cmpq	%r8, %rcx
	jge	 .L4
	cmpl	%esi, 4(%rdi,%r9,4)
	jne	 .L4
	addl	$1, %r9d
.L3:
	movl	%r9d, %eax
.L0:
	retq