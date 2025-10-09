multiply_evens:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$1, %edx
	jne	 .L1
	xorl	%edx, %edx
.L3:
	testb	$1, %r8b
	je	 .L0
	movl	(%rdi,%rdx,4), %eax
	subl	(%rsi,%rdx,4), %eax
	testb	$1, %al
	jne	 .L0
	imull	(%rsi), %eax
	movl	%eax, (%rcx)
.L0:
	retq
.L1:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%edx, %edx
	jmp	 .L2
	nop
.L5:
	addq	$2, %rdx
	cmpq	%rdx, %r9
	je	 .L3
.L2:
	movl	(%rdi,%rdx,4), %eax
	subl	(%rsi,%rdx,4), %eax
	testb	$1, %al
	je	 .L4
	movl	4(%rdi,%rdx,4), %eax
	subl	4(%rsi,%rdx,4), %eax
	testb	$1, %al
	jne	 .L5
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	imull	(%rsi), %eax
	movl	%eax, (%rcx)
	movl	4(%rdi,%rdx,4), %eax
	subl	4(%rsi,%rdx,4), %eax
	testb	$1, %al
	jne	 .L5
.L6:
	imull	(%rsi), %eax
	movl	%eax, (%rcx)
	jmp	 .L5