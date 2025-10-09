evens:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	movl	$0, %r9d
	cmpl	$1, %edx
	jne	 .L1
.L3:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	(%rdi,%rax,4), %eax
	testb	$1, %al
	jne	 .L0
	movslq	%r9d, %rcx
	movl	%eax, (%rsi,%rcx,4)
.L0:
	popq	%rbx
	popq	%r14
	retq
.L1:
	leal	-1(%rdx), %r8d
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
.L5:
	addl	%r11d, %r14d
	movslq	%r9d, %rcx
	movl	%r10d, (%rsi,%rcx,4)
.L7:
	movl	%r14d, %r9d
.L6:
	addq	$2, %rax
	cmpq	%r8, %rax
	jae	 .L3
.L2:
	movl	%r9d, %r14d
	movl	(%rdi,%rax,4), %ecx
	testb	$1, %cl
	jne	 .L4
	leal	1(%r14), %r9d
	movslq	%r14d, %rbx
	movl	%ecx, (%rsi,%rbx,4)
	movl	4(%rdi,%rax,4), %r10d
	movl	$2, %r11d
	testb	$1, %r10b
	je	 .L5
	jmp	 .L6
	nop
.L4:
	movl	4(%rdi,%rax,4), %r10d
	movl	$1, %r11d
	movl	%r14d, %r9d
	testb	$1, %r10b
	je	 .L5
	jmp	 .L7