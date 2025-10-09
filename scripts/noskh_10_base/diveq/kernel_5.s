diveq:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r8
	cmpq	$1, %rdx
	jne	 .L1
	xorl	%ecx, %ecx
	jmp	 .L2
.L1:
	movq	%r8, %r10
	xorl	%ecx, %ecx
	andq	$-2, %r10
	je	 .L3
	nopl	(%rax)
.L4:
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
	jb	 .L4
.L3:
	testb	$1, %r8b
	je	 .L0
.L2:
	movl	(%rdi,%rcx,4), %eax
	cltd
	idivl	(%rsi,%rcx,4)
	movl	%eax, (%rdi,%rcx,4)
.L0:
	retq