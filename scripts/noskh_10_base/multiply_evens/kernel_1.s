multiply_evens:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	andl	$-2, %r8d
	je	 .L1
	movl	%r8d, %r9d
	xorl	%eax, %eax
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L3:
	addq	$2, %rax
	cmpq	%r9, %rax
	jae	 .L1
.L2:
	movl	(%rdi,%rax,4), %r10d
	subl	(%rsi,%rax,4), %r10d
	testb	$1, %r10b
	jne	 .L3
	imull	(%rsi), %r10d
	movl	%r10d, (%rdx)
	movl	4(%rdi,%rax,4), %r10d
	subl	4(%rsi,%rax,4), %r10d
	testb	$1, %r10b
	jne	 .L3
	imull	(%rsi), %r10d
	movl	%r10d, (%rdx)
	jmp	 .L3
.L1:
	testb	$1, %cl
	je	 .L0
	movslq	%r8d, %rcx
	movl	(%rdi,%rcx,4), %eax
	subl	(%rsi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L0
	imull	(%rsi), %eax
	movl	%eax, (%rdx)
.L0:
	retq