prod_n_squared:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jl	 .L0
	movl	%edi, %eax
	leaq	-1(%rax), %r8
	addq	$-2, %rax
	movl	%r8d, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	 .L1
	movl	$1, %edx
	movl	$1, %eax
	testq	%r9, %r9
	jne	 .L2
	jmp	 .L0
.L1:
	andq	$-4, %r8
	negq	%r8
	movl	$1, %eax
	movl	$2, %edx
	nopw	(%rax,%rax)
.L3:
	leal	-1(%rdx), %edi
	imull	%edi, %edi
	movl	%edx, %esi
	imull	%esi, %esi
	imulq	%rax, %rsi
	leal	1(%rdx), %ecx
	imull	%ecx, %ecx
	imulq	%rdi, %rcx
	leal	2(%rdx), %eax
	imull	%eax, %eax
	imulq	%rsi, %rax
	imulq	%rcx, %rax
	leaq	(%r8,%rdx), %rcx
	addq	$4, %rcx
	addq	$4, %rdx
	cmpq	$2, %rcx
	jne	 .L3
	addq	$-1, %rdx
	testq	%r9, %r9
	je	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movl	%edx, %ecx
	imull	%ecx, %ecx
	imulq	%rcx, %rax
	addq	$1, %rdx
	addq	$-1, %r9
	jne	 .L2
.L0:
	retq