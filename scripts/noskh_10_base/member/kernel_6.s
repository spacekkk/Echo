member:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	cmpl	$9, %esi
	jb	 .L1
	movl	%esi, %ecx
	andl	$-8, %ecx
	je	 .L1
	movl	%ecx, %r8d
	xorl	%ecx, %ecx
.L2:
	movb	$1, %al
	cmpl	%edx, (%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 4(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 8(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 12(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 16(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 20(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 24(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 28(%rdi,%rcx,4)
	je	 .L0
	addq	$8, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
	movl	%ecx, %eax
.L1:
	cmpl	%esi, %eax
	jge	 .L3
	movl	%eax, %ecx
	movl	%esi, %r8d
	addq	$-1, %r8
.L4:
	cmpl	%edx, (%rdi,%rcx,4)
	sete	%al
	je	 .L0
	leaq	1(%rcx), %rsi
	cmpq	%rcx, %r8
	movq	%rsi, %rcx
	jne	 .L4
.L0:
	retq
.L3:
	xorl	%eax, %eax
	retq