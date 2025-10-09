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
	movl	$4294967295, %eax
	xorl	%ecx, %ecx
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	cmpl	%esi, 4(%rdi,%rcx,4)
	je	 .L3
	addq	$2, %rcx
	cmpl	%edx, %ecx
	jge	 .L4
.L2:
	cmpl	$-1, %eax
	jne	 .L5
	cmpl	%esi, (%rdi,%rcx,4)
	jne	 .L5
	movl	%ecx, %eax
	addq	$2, %rcx
	cmpl	%edx, %ecx
	jl	 .L2
	jmp	 .L4
.L3:
	addl	$1, %ecx
	movl	%ecx, %eax
.L4:
	retq