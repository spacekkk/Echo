last_zero_idx:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	leaq	-1(%r8), %rax
	movl	%r8d, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	 .L1
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	andl	$-4, %r8d
	xorl	%edx, %edx
	xorl	%eax, %eax
	nopl	(%rax)
.L3:
	cmpl	$0, (%rdi,%rdx,4)
	cmovel	%edx, %eax
	cmpl	$0, 4(%rdi,%rdx,4)
	leal	1(%rdx), %esi
	cmovnel	%eax, %esi
	leal	2(%rdx), %ecx
	cmpl	$0, 8(%rdi,%rdx,4)
	cmovnel	%esi, %ecx
	leal	3(%rdx), %eax
	cmpl	$0, 12(%rdi,%rdx,4)
	cmovnel	%ecx, %eax
	addq	$4, %rdx
	cmpq	%r8, %rdx
	jne	 .L3
.L2:
	testq	%r9, %r9
	je	 .L4
nopw	%cs:(%rax,%rax)
.L5:
	cmpl	$0, (%rdi,%rdx,4)
	cmovel	%edx, %eax
	addq	$1, %rdx
	addq	$-1, %r9
	jne	 .L5
.L4:
	retq