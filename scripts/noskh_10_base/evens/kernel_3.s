evens:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	xorl	%r9d, %r9d
	movl	$1, %edx
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L3:
	leaq	2(%rdx), %rax
	addq	$1, %rdx
	cmpq	%r8, %rdx
	movq	%rax, %rdx
	jae	 .L0
.L1:
	movl	-4(%rdi,%rdx,4), %eax
	testb	$1, %al
	jne	 .L2
	movslq	%r9d, %rcx
	addl	$1, %r9d
	movl	%eax, (%rsi,%rcx,4)
.L2:
	cmpq	%r8, %rdx
	jae	 .L3
	movl	(%rdi,%rdx,4), %eax
	testb	$1, %al
	jne	 .L3
	movslq	%r9d, %rcx
	addl	$1, %r9d
	movl	%eax, (%rsi,%rcx,4)
	jmp	 .L3
.L0:
	retq