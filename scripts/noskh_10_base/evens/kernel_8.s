evens:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	leal	-1(%rdx), %r8d
	xorl	%r10d, %r10d
	cmpl	$1, %edx
	je	 .L1
	movl	%r8d, %r9d
	xorl	%eax, %eax
	xorl	%r10d, %r10d
	jmp	 .L2
	nopw	(%rax,%rax)
.L5:
	addq	$2, %rax
	cmpq	%r9, %rax
	jae	 .L3
.L2:
	movl	(%rdi,%rax,4), %ecx
	testb	$1, %cl
	je	 .L4
	movl	4(%rdi,%rax,4), %ecx
	testb	$1, %cl
	jne	 .L5
	jmp	 .L6
	nopl	(%rax)
.L4:
	movslq	%r10d, %r11
	addl	$1, %r10d
	movl	%ecx, (%rsi,%r11,4)
	movl	4(%rdi,%rax,4), %ecx
	testb	$1, %cl
	jne	 .L5
.L6:
	movslq	%r10d, %r11
	addl	$1, %r10d
	movl	%ecx, (%rsi,%r11,4)
	jmp	 .L5
.L3:
	testb	$1, %dl
	je	 .L0
.L1:
	movslq	%r8d, %rax
	movl	(%rdi,%rax,4), %eax
	testb	$1, %al
	jne	 .L0
	movslq	%r10d, %rcx
	movl	%eax, (%rsi,%rcx,4)
.L0:
	retq