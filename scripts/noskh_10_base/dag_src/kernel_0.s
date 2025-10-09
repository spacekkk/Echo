check_arrays:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %ecx
	andl	$-8, %ecx
	xorl	%esi, %esi
.L2:
	movb	$1, %al
	cmpl	$0, (%rdi,%rsi,4)
	jne	 .L0
	cmpl	$0, 4(%rdi,%rsi,4)
	jne	 .L0
	cmpl	$0, 8(%rdi,%rsi,4)
	jne	 .L0
	cmpl	$0, 12(%rdi,%rsi,4)
	jne	 .L0
	cmpl	$0, 16(%rdi,%rsi,4)
	jne	 .L0
	cmpl	$0, 20(%rdi,%rsi,4)
	jne	 .L0
	cmpl	$0, 24(%rdi,%rsi,4)
	jne	 .L0
	cmpl	$0, 28(%rdi,%rsi,4)
	jne	 .L0
	addq	$8, %rsi
	cmpq	%rcx, %rsi
	jb	 .L2
	movl	%esi, %eax
.L1:
	cmpl	%edx, %eax
	jge	 .L3
	movl	%eax, %eax
	movl	%edx, %ecx
	addq	$-1, %rcx
nopw	%cs:(%rax,%rax)
.L5:
	movl	(%rdi,%rax,4), %edx
	testl	%edx, %edx
	jne	 .L4
	leaq	1(%rax), %rsi
	cmpq	%rax, %rcx
	movq	%rsi, %rax
	jne	 .L5
.L4:
	testl	%edx, %edx
	setne	%al
.L0:
	retq
.L3:
	xorl	%eax, %eax
	retq