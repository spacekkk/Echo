search:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	cmpl	$1, %edx
	jne	 .L1
	xorl	%eax, %eax
	cmpl	%esi, (%rdi)
	setne	%al
	negl	%eax
	retq
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	movl	%edx, %r8d
	movl	$4294967295, %eax
	xorl	%r9d, %r9d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
.L4:
	addq	$2, %r9
	cmpl	%edx, %r9d
	jge	 .L3
.L2:
	cmpl	$-1, %eax
	jne	 .L4
	cmpl	%esi, (%rdi,%r9,4)
	movl	$4294967295, %eax
	cmovel	%r9d, %eax
	leaq	1(%r9), %rcx
	cmpq	%r8, %rcx
	jge	 .L4
	cmpl	$-1, %eax
	jne	 .L4
	movl	$4294967295, %eax
	cmpl	%esi, 4(%rdi,%r9,4)
	jne	 .L4
	addl	$1, %r9d
	movl	%r9d, %eax
.L3:
	retq