member:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	xorl	%ecx, %ecx
	movq	%rsi, %r8
	andq	$-8, %r8
	je	 .L1
	xorl	%ecx, %ecx
	movl	$1, %eax
.L3:
	cmpl	%edx, (%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, 4(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, 8(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, 12(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, 16(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, 20(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, 24(%rdi,%rcx,4)
	je	 .L2
	cmpl	%edx, 28(%rdi,%rcx,4)
	je	 .L2
	addq	$8, %rcx
	cmpq	%r8, %rcx
	jb	 .L3
.L1:
	cmpq	%rsi, %rcx
	jae	 .L0
nopw	%cs:(%rax,%rax)
	nop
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