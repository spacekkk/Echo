triangle_prod:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jl	 .L0
	leal	-2(%rdi), %eax
	addl	$-1, %edi
	movl	%edi, %r8d
	andl	$3, %r8d
	cmpl	$3, %eax
	jae	 .L1
	movl	$1, %eax
	movl	$4294967295, %esi
	xorl	%edx, %edx
	testl	%r8d, %r8d
	jne	 .L2
	jmp	 .L0
.L1:
	andl	$-4, %edi
	movl	$1, %eax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nop
.L3:
	leal	-1(%rdx), %r9d
	imulq	%rdx, %r9
	shrq	%r9
	addl	%edx, %r9d
	imull	%eax, %r9d
	movq	%rdx, %rax
	orq	$1, %rax
	movl	%edx, %ecx
	imulq	%rax, %rcx
	shrq	%rcx
	addl	%eax, %ecx
	movq	%rdx, %rax
	orq	$2, %rax
	leal	1(%rdx), %esi
	imulq	%rax, %rsi
	shrq	%rsi
	addl	%eax, %esi
	imull	%ecx, %esi
	imull	%r9d, %esi
	movq	%rdx, %rcx
	orq	$3, %rcx
	leal	2(%rdx), %eax
	imulq	%rcx, %rax
	shrq	%rax
	addl	%ecx, %eax
	imull	%esi, %eax
	addq	$4, %rdx
	cmpl	%edx, %edi
	jne	 .L3
	leal	-1(%rdx), %esi
	testl	%r8d, %r8d
	je	 .L0
nopw	%cs:(%rax,%rax)
	nop
.L2:
	movl	%esi, %ecx
	imulq	%rdx, %rcx
	shrq	%rcx
	addl	%edx, %ecx
	imull	%ecx, %eax
	addq	$1, %rdx
	addl	$1, %esi
	addl	$-1, %r8d
	jne	 .L2
.L0:
	retq