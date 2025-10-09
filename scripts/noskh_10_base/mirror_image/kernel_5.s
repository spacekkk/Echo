mirror_image:
	.cfi_startproc
	movl	$1, %eax
	testl	%edx, %edx
	jle	 .L0
	xorl	%r8d, %r8d
	movl	$0, %eax
	cmpl	$1, %edx
	je	 .L1
	movl	%edx, %r9d
	addq	$-1, %r9
	xorl	%eax, %eax
	xorl	%r8d, %r8d
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movl	(%rdi,%r8,4), %ecx
	cmpl	(%rsi,%r9,4), %ecx
	jne	 .L0
	addq	$1, %r8
	addq	$-1, %r9
	cmpq	%r9, %r8
	jl	 .L2
	movl	%r8d, %eax
	notl	%eax
	addl	%edx, %eax
.L1:
	cmpl	%eax, %r8d
	jne	 .L3
	movl	%r8d, %eax
	movl	(%rdi,%rax,4), %ecx
	movslq	%r8d, %rdx
	xorl	%eax, %eax
	cmpl	(%rsi,%rdx,4), %ecx
	jne	 .L0
.L3:
	movl	$1, %eax
.L0:
	retq