str_ncmp:
	.cfi_startproc
	movb	(%rdi), %r8b
	xorl	%eax, %eax
	testb	%r8b, %r8b
	je	 .L0
	movb	(%rsi), %r10b
	testb	%r10b, %r10b
	je	 .L0
	testl	%edx, %edx
	jle	 .L0
	movb	1(%rdi), %al
	testb	%al, %al
	je	 .L1
	movl	%edx, %r9d
	movl	$1, %edx
nopw	%cs:(%rax,%rax)
	nop
.L2:
	movzbl	(%rsi,%rdx), %ecx
	testb	%cl, %cl
	je	 .L1
	cmpq	%r9, %rdx
	jae	 .L1
	movl	%eax, %r11d
	movzbl	1(%rdi,%rdx), %eax
	addq	$1, %rdx
	movl	%r11d, %r8d
	movl	%ecx, %r10d
	testb	%al, %al
	jne	 .L2
.L1:
	movzbl	%r10b, %ecx
	movzbl	%r8b, %eax
	subl	%ecx, %eax
.L0:
	retq