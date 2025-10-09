member:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	xorl	%ecx, %ecx
	cmpq	$8, %rsi
	jb	 .L1
	movl	$7, %ecx
	movl	$1, %eax
.L3:
	cmpl	%edx, -28(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, -24(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, -20(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, -16(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, -12(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, -8(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, -4(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, (%rdi,%rcx,4)
	je	 .L2
	addq	$8, %rcx
	cmpq	%rsi, %rcx
	jb	 .L3
	addq	$-7, %rcx
.L1:
	cmpq	%rsi, %rcx
	jae	 .L0
	nopl	(%rax,%rax)
.L5:
	cmpl	%edx, (%rdi,%rcx,4)
	je	 .L4
	addq	$1, %rcx
	cmpq	%rcx, %rsi
	jne	 .L5
.L0:
	xorl	%eax, %eax
	retq
.L4:
	movl	$1, %eax
.L2:
	retq