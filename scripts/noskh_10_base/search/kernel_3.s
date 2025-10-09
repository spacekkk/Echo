search:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$1, %esi
	jne	 .L1
	xorl	%eax, %eax
	cmpl	%edx, (%rdi)
	setne	%al
	negl	%eax
	retq
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	movl	%esi, %eax
	addq	$-1, %rax
	movq	%rax, %r8
	shrq	%r8
	addq	$1, %r8
	cmpq	$2, %rax
	jae	 .L2
	movl	$4294967295, %eax
	xorl	%ecx, %ecx
.L6:
	testb	$1, %r8b
	je	 .L3
	cmpl	$-1, %eax
	je	 .L4
.L3:
	retq
.L2:
	movq	%r8, %rsi
	andq	$-2, %rsi
	movl	$4294967295, %r9d
	xorl	%ecx, %ecx
	movl	$4294967295, %eax
	jmp	 .L5
.L9:
	leal	3(%rcx), %eax
	cmpl	%edx, 12(%rdi,%rcx,4)
	cmovnel	%r9d, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L8:
	addq	$4, %rcx
	addq	$-2, %rsi
	je	 .L6
.L5:
	cmpl	$-1, %eax
	je	 .L7
	cmpl	$-1, %eax
	jne	 .L8
.L11:
	cmpl	%edx, 8(%rdi,%rcx,4)
	jne	 .L9
	leaq	2(%rcx), %rax
	jmp	 .L8
.L7:
	cmpl	%edx, (%rdi,%rcx,4)
	jne	 .L10
	movl	%ecx, %eax
	cmpl	$-1, %eax
	jne	 .L8
	jmp	 .L11
.L10:
	leal	1(%rcx), %eax
	cmpl	%edx, 4(%rdi,%rcx,4)
	cmovnel	%r9d, %eax
	cmpl	$-1, %eax
	jne	 .L8
	jmp	 .L11
.L4:
	movl	%ecx, %eax
	cmpl	%edx, (%rdi,%rcx,4)
	je	 .L3
	orq	$1, %rcx
	cmpl	%edx, (%rdi,%rcx,4)
	movl	$4294967295, %eax
	cmovel	%ecx, %eax
	retq