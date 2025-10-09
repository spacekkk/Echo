last_zero_idx:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	andl	$3, %r8d
	andl	$-4, %esi
	je	 .L1
	movl	%esi, %r9d
	xorl	%edx, %edx
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L2:
	cmpl	$0, (%rdi,%rdx,4)
	cmovel	%edx, %eax
	cmpl	$0, 4(%rdi,%rdx,4)
	leal	1(%rdx), %ecx
	cmovnel	%eax, %ecx
	leal	2(%rdx), %esi
	cmpl	$0, 8(%rdi,%rdx,4)
	cmovnel	%ecx, %esi
	leal	3(%rdx), %eax
	cmpl	$0, 12(%rdi,%rdx,4)
	cmovnel	%esi, %eax
	addq	$4, %rdx
	cmpq	%r9, %rdx
	jb	 .L2
	testl	%r8d, %r8d
	jne	 .L3
.L4:
	retq
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%eax, %eax
	xorl	%edx, %edx
	testl	%r8d, %r8d
	je	 .L4
.L3:
	cmpl	$0, (%rdi,%rdx,4)
	cmovel	%edx, %eax
	cmpl	$1, %r8d
	je	 .L4
	movq	%rdx, %rcx
	orq	$1, %rcx
	cmpl	$0, (%rdi,%rcx,4)
	cmovel	%ecx, %eax
	cmpl	$2, %r8d
	je	 .L4
	orq	$2, %rdx
	cmpl	$0, (%rdi,%rdx,4)
	cmovel	%edx, %eax
	retq