evens:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	cmpl	$1, %edx
	jne	 .L1
	movl	(%rdi), %eax
	testb	$1, %al
	jne	 .L0
	movl	%eax, (%rsi)
	retq
.L1:
	movl	%edx, %r8d
	andl	$-2, %r8d
	je	 .L2
	movl	%r8d, %r9d
	xorl	%ecx, %ecx
	xorl	%r10d, %r10d
	jmp	 .L3
	nopl	(%rax)
.L6:
	addq	$2, %rcx
	cmpq	%r9, %rcx
	jae	 .L4
.L3:
	movl	(%rdi,%rcx,4), %eax
	testb	$1, %al
	je	 .L5
	movl	4(%rdi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L6
	jmp	 .L7
	nopw	(%rax,%rax)
.L5:
	movslq	%r10d, %r11
	addl	$1, %r10d
	movl	%eax, (%rsi,%r11,4)
	movl	4(%rdi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L6
.L7:
	movslq	%r10d, %r11
	addl	$1, %r10d
	movl	%eax, (%rsi,%r11,4)
	jmp	 .L6
.L2:
	xorl	%r10d, %r10d
.L4:
	cmpl	%edx, %r8d
	je	 .L0
	addl	$-1, %edx
	movl	(%rdi,%rdx,4), %eax
	testb	$1, %al
	jne	 .L0
	movslq	%r10d, %rcx
	movl	%eax, (%rsi,%rcx,4)
.L0:
	retq