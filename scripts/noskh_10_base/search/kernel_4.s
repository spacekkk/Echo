search:
	.cfi_startproc
	movl	$4294967295, %eax
	testl	%esi, %esi
	jle	 .L0
	cmpl	$1, %esi
	jne	 .L1
	xorl	%eax, %eax
	cmpl	%edx, (%rdi)
	setne	%al
	negl	%eax
	retq
.L1:
	andl	$-2, %esi
	movl	$1, %ecx
.L3:
	cmpl	%edx, (%rdi,%rcx,4)
	je	 .L2
	leaq	2(%rcx), %r8
	addq	$1, %rcx
	cmpq	%rsi, %rcx
	movq	%r8, %rcx
	jb	 .L3
.L0:
	retq
.L2:
	movl	%ecx, %eax
	retq