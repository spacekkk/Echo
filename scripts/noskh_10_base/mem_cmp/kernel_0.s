mem_cmp:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	xorl	%r9d, %r9d
	movl	%edx, %eax
	andl	$-2, %eax
	je	 .L1
	movl	%eax, %r8d
	xorl	%r9d, %r9d
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movzbl	(%rdi,%r9), %eax
	movzbl	(%rsi,%r9), %ecx
	subl	%ecx, %eax
	jne	 .L2
	movzbl	1(%rdi,%r9), %eax
	movzbl	1(%rsi,%r9), %ecx
	subl	%ecx, %eax
	jne	 .L2
	addq	$2, %r9
	cmpq	%r8, %r9
	jb	 .L3
.L1:
	movl	$0, %eax
	cmpl	%edx, %r9d
	jge	 .L2
	movl	%r9d, %ecx
	movzbl	(%rdi,%rcx), %eax
	movzbl	(%rsi,%rcx), %ecx
	subl	%ecx, %eax
.L2:
	retq
.L0:
	xorl	%eax, %eax
	retq