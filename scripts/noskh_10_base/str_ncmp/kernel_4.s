str_ncmp:
	.cfi_startproc
	movb	(%rdi), %r9b
	testb	%r9b, %r9b
	je	 .L0
	testl	%edx, %edx
	jle	 .L0
	movb	(%rsi), %al
	testb	%al, %al
	je	 .L1
	movl	%edx, %r8d
	xorl	%ecx, %ecx
	movl	$1, %edx
	nopl	(%rax)
.L3:
	movl	%ecx, %r10d
	movzbl	%al, %r11d
	movzbl	%r9b, %eax
	movl	%eax, %ecx
	subl	%r11d, %ecx
	testl	%r10d, %r10d
	cmovnel	%r10d, %ecx
	testb	%al, %al
	je	 .L2
	cmpq	%r8, %rdx
	jae	 .L2
	movzbl	(%rdi,%rdx), %r9d
	movzbl	(%rsi,%rdx), %eax
	addq	$1, %rdx
	testb	%al, %al
	jne	 .L3
.L2:
	xorl	%eax, %eax
	testl	%ecx, %ecx
	setne	%cl
	js	 .L4
.L5:
	movb	%cl, %al
	retq
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	testl	%ecx, %ecx
	setne	%cl
	jns	 .L5
.L4:
	movl	$4294967295, %eax
	retq