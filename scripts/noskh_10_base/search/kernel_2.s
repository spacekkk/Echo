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
	addl	$-1, %edx
	xorl	%ecx, %ecx
	nopl	(%rax)
.L4:
	cmpl	%esi, (%rdi,%rcx,4)
	je	 .L2
	cmpl	%esi, 4(%rdi,%rcx,4)
	je	 .L3
	addq	$2, %rcx
	cmpl	%ecx, %edx
	jg	 .L4
.L0:
	retq
.L3:
	addl	$1, %ecx
.L2:
	movl	%ecx, %eax
	retq