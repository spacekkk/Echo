mirror_image:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$8, %edx
	jl	 .L0
	movl	%edx, %r8d
	shrl	%edx
	addq	$-1, %r8
	xorl	%r9d, %r9d
nopw	%cs:(%rax,%rax)
.L2:
	movl	(%rdi,%r9,4), %ecx
	cmpl	(%rsi,%r8,4), %ecx
	jne	 .L1
	movl	(%rdi,%r8,4), %ecx
	cmpl	(%rsi,%r9,4), %ecx
	jne	 .L1
	addq	$1, %r9
	addq	$-1, %r8
	cmpq	%r9, %rdx
	jne	 .L2
.L0:
	retq
.L1:
	xorl	%eax, %eax
	retq