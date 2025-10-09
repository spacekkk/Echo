str_ncpy:
	.cfi_startproc
	movb	(%rsi), %al
	testb	%al, %al
	je	 .L0
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %edx
	xorl	%ecx, %ecx
	nop
.L2:
	movb	%al, (%rdi,%rcx)
	movzbl	1(%rsi,%rcx), %eax
	addq	$1, %rcx
	testb	%al, %al
	je	 .L1
	cmpq	%rdx, %rcx
	jb	 .L2
.L1:
	cmpq	%rdx, %rcx
	jb	 .L3
.L4:
	retq
.L0:
	testl	%edx, %edx
	jle	 .L4
	xorl	%ecx, %ecx
.L3:
	movb	$0, (%rdi,%rcx)
	retq