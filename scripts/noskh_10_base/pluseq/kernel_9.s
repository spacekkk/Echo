pluseq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	leal	-8(%rdx), %r9d
	movl	%edx, %r8d
	xorl	%ecx, %ecx
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movslq	%ecx, %r10
	movl	(%rsi,%r10,4), %eax
	addl	%eax, (%rdi,%r10,4)
	addl	$1, %ecx
.L3:
	cmpl	%edx, %ecx
	jge	 .L0
.L1:
	cmpl	%r9d, %ecx
	jg	 .L2
	cmpl	%edx, %ecx
	jge	 .L3
	movslq	%ecx, %rax
	movl	(%rsi,%rax,4), %ecx
	addl	%ecx, (%rdi,%rax,4)
	leaq	1(%rax), %rcx
	cmpq	%r8, %rcx
	jge	 .L3
	movl	4(%rsi,%rax,4), %ecx
	addl	%ecx, 4(%rdi,%rax,4)
	leaq	2(%rax), %rcx
	cmpq	%r8, %rcx
	jge	 .L3
	movl	8(%rsi,%rax,4), %ecx
	addl	%ecx, 8(%rdi,%rax,4)
	leaq	3(%rax), %rcx
	cmpq	%r8, %rcx
	jge	 .L3
	movl	12(%rsi,%rax,4), %ecx
	addl	%ecx, 12(%rdi,%rax,4)
	leaq	4(%rax), %rcx
	cmpq	%r8, %rcx
	jge	 .L3
	movl	16(%rsi,%rax,4), %ecx
	addl	%ecx, 16(%rdi,%rax,4)
	leaq	5(%rax), %rcx
	cmpq	%r8, %rcx
	jge	 .L3
	movl	20(%rsi,%rax,4), %ecx
	addl	%ecx, 20(%rdi,%rax,4)
	leaq	6(%rax), %rcx
	cmpq	%r8, %rcx
	jge	 .L3
	movl	24(%rsi,%rax,4), %ecx
	addl	%ecx, 24(%rdi,%rax,4)
	leaq	7(%rax), %rcx
	cmpq	%r8, %rcx
	jge	 .L3
	movl	28(%rsi,%rax,4), %ecx
	addl	%ecx, 28(%rdi,%rax,4)
	addq	$8, %rax
	movq	%rax, %rcx
	jmp	 .L3
.L0:
	retq