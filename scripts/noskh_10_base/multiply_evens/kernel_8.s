multiply_evens:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %eax
	andl	$-2, %eax
	je	 .L1
	movl	%eax, %r8d
	xorl	%eax, %eax
	jmp	 .L2
nopw	%cs:(%rax,%rax)
.L4:
	addq	$2, %rax
	cmpq	%r8, %rax
	jae	 .L1
.L2:
	movl	(%rdi,%rax,4), %r9d
	subl	(%rsi,%rax,4), %r9d
	testb	$1, %r9b
	je	 .L3
	movl	4(%rdi,%rax,4), %r9d
	subl	4(%rsi,%rax,4), %r9d
	testb	$1, %r9b
	jne	 .L4
	jmp	 .L5
	nopl	(%rax)
.L3:
	imull	(%rsi), %r9d
	movl	%r9d, (%rdx)
	movl	4(%rdi,%rax,4), %r9d
	subl	4(%rsi,%rax,4), %r9d
	testb	$1, %r9b
	jne	 .L4
.L5:
	imull	(%rsi), %r9d
	movl	%r9d, (%rdx)
	jmp	 .L4
.L1:
	testb	$1, %cl
	je	 .L0
	addl	$-1, %ecx
	movl	(%rdi,%rcx,4), %eax
	subl	(%rsi,%rcx,4), %eax
	testb	$1, %al
	jne	 .L0
	imull	(%rsi), %eax
	movl	%eax, (%rdx)
.L0:
	retq