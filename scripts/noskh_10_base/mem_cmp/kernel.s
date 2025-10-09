mem_cmp:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$1, %edx
	jne	 .L1
	xorl	%eax, %eax
	xorl	%edx, %edx
.L5:
	testb	$1, %r8b
	je	 .L2
	testl	%edx, %edx
	jne	 .L2
	movsbl	(%rdi,%rax), %edx
	movsbl	(%rsi,%rax), %eax
	subl	%eax, %edx
.L2:
	xorl	%ecx, %ecx
	movl	$1, %eax
	testl	%edx, %edx
	setne	%dl
	jle	 .L3
	retq
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	xorl	%eax, %eax
	xorl	%edx, %edx
	jmp	 .L4
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	addq	$2, %rax
	cmpq	%rax, %r9
	je	 .L5
.L4:
	testl	%edx, %edx
	je	 .L6
	testl	%edx, %edx
	jne	 .L7
	jmp	 .L8
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movsbl	(%rdi,%rax), %edx
	movsbl	(%rsi,%rax), %ecx
	subl	%ecx, %edx
	testl	%edx, %edx
	jne	 .L7
.L8:
	movsbl	1(%rdi,%rax), %edx
	movsbl	1(%rsi,%rax), %ecx
	subl	%ecx, %edx
	jmp	 .L7
.L3:
	movb	%dl, %cl
	negl	%ecx
	movl	%ecx, %eax
	retq