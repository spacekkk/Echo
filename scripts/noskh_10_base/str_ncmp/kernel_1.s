str_ncmp:
	.cfi_startproc
	movb	(%rdi), %al
	testb	%al, %al
	je	 .L0
	testl	%edx, %edx
	je	 .L1
	movslq	%edx, %r9
	movl	%edx, %r8d
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movzbl	(%rsi,%rdx), %ecx
	testl	%ecx, %ecx
	je	 .L1
	cmpq	%r9, %rdx
	jge	 .L1
	movzbl	%al, %eax
	subl	%ecx, %eax
	jne	 .L2
	movzbl	1(%rdi,%rdx), %eax
	testb	%al, %al
	je	 .L1
	addq	$1, %rdx
	cmpq	%r8, %rdx
	jb	 .L3
.L1:
	xorl	%eax, %eax
.L2:
	xorl	%ecx, %ecx
	testl	%eax, %eax
	setg	%cl
	sarl	$31, %eax
	addl	%ecx, %eax
	retq
.L0:
	xorl	%eax, %eax
	retq