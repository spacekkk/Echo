array_compare:
	.cfi_startproc
	movl	$1, %eax
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %ecx
	andl	$-8, %ecx
	je	 .L1
	movl	%ecx, %r8d
	xorl	%r9d, %r9d
.L3:
	movl	(%rdi,%r9,4), %ecx
	cmpl	(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	4(%rdi,%r9,4), %ecx
	cmpl	4(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	8(%rdi,%r9,4), %ecx
	cmpl	8(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	12(%rdi,%r9,4), %ecx
	cmpl	12(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	16(%rdi,%r9,4), %ecx
	cmpl	16(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	20(%rdi,%r9,4), %ecx
	cmpl	20(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	24(%rdi,%r9,4), %ecx
	cmpl	24(%rsi,%r9,4), %ecx
	jne	 .L2
	movl	28(%rdi,%r9,4), %ecx
	cmpl	28(%rsi,%r9,4), %ecx
	jne	 .L2
	addq	$8, %r9
	cmpq	%r8, %r9
	jb	 .L3
	jmp	 .L4
.L1:
	xorl	%r9d, %r9d
.L4:
	cmpl	%edx, %r9d
	jge	 .L0
	movl	%r9d, %ecx
	movl	%edx, %r8d
nopw	%cs:(%rax,%rax)
	nop
.L5:
	movl	(%rdi,%rcx,4), %edx
	cmpl	(%rsi,%rcx,4), %edx
	jne	 .L2
	addq	$1, %rcx
	cmpq	%rcx, %r8
	jne	 .L5
.L0:
	retq
.L2:
	xorl	%eax, %eax
	retq