evens:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$1, %edx
	jne	 .L1
	xorl	%edx, %edx
	xorl	%ecx, %ecx
.L3:
	testb	$1, %r8b
	je	 .L0
	movl	(%rdi,%rdx,4), %eax
	testb	$1, %al
	jne	 .L0
	movslq	%ecx, %rcx
	movl	%eax, (%rsi,%rcx,4)
.L0:
	retq
.L1:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L5:
	addq	$2, %rdx
	cmpq	%rdx, %r9
	je	 .L3
.L2:
	movl	(%rdi,%rdx,4), %eax
	testb	$1, %al
	je	 .L4
	movl	4(%rdi,%rdx,4), %eax
	testb	$1, %al
	jne	 .L5
	jmp	 .L6
	nopw	(%rax,%rax)
.L4:
	movslq	%ecx, %rcx
	movl	%eax, (%rsi,%rcx,4)
	addl	$1, %ecx
	movl	4(%rdi,%rdx,4), %eax
	testb	$1, %al
	jne	 .L5
.L6:
	movslq	%ecx, %rcx
	movl	%eax, (%rsi,%rcx,4)
	addl	$1, %ecx
	jmp	 .L5