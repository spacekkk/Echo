str_cmp:
	.cfi_startproc
	xorl	%ecx, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L1:
	movl	%eax, %r8d
	movzbl	(%rdi,%rcx), %r9d
	movzbl	(%rsi,%rcx), %edx
	movl	%r9d, %eax
	subl	%edx, %eax
	testl	%r8d, %r8d
	cmovnel	%r8d, %eax
	testl	%r9d, %r9d
	je	 .L0
	addq	$1, %rcx
	testb	%dl, %dl
	jne	 .L1
.L0:
	retq