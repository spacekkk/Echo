diveq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$1, %edx
	jne	 .L1
	xorl	%ecx, %ecx
	jmp	 .L2
.L1:
	leal	-1(%r8), %r10d
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
.L3:
	movl	(%rdi,%rcx,4), %eax
	movl	4(%rdi,%rcx,4), %r9d
	cltd
	idivl	(%rsi,%rcx,4)
	movl	%eax, (%rdi,%rcx,4)
	movl	%r9d, %eax
	cltd
	idivl	4(%rsi,%rcx,4)
	movl	%eax, 4(%rdi,%rcx,4)
	addq	$2, %rcx
	cmpq	%r10, %rcx
	jb	 .L3
	testb	$1, %r8b
	je	 .L0
	andl	$-2, %ecx
.L2:
	movl	(%rdi,%rcx,4), %eax
	cltd
	idivl	(%rsi,%rcx,4)
	movl	%eax, (%rdi,%rcx,4)
.L0:
	retq