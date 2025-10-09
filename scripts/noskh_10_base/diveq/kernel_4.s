diveq:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	movl	%edx, %eax
	andl	$-2, %eax
	je	 .L1
	movl	%eax, %r10d
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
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
	jb	 .L2
	testb	$1, %r8b
	je	 .L0
.L3:
	movl	(%rdi,%rcx,4), %eax
	cltd
	idivl	(%rsi,%rcx,4)
	movl	%eax, (%rdi,%rcx,4)
.L0:
	retq
.L1:
	xorl	%ecx, %ecx
	testb	$1, %r8b
	jne	 .L3
	jmp	 .L0