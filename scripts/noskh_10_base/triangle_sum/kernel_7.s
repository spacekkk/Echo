triangle_sum:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	$3, %edi
	jl	 .L0
	cmpl	$10, %edi
	jb	 .L1
	leal	-2(%rdi), %r8d
	movl	%r8d, %edx
	andl	$-8, %edx
	leal	(%rdx,%rdx), %eax
	addl	$1, %eax
	movslq	%edx, %rsi
	cltq
	leaq	(%rsi,%rax), %r9
	addq	$-1, %r9
	xorl	%eax, %eax
	nop
.L2:
	leal	-1(%rdx), %esi
	imull	%edx, %esi
	movl	%esi, %ecx
	shrl	$31, %ecx
	addl	%esi, %ecx
	sarl	%ecx
	addl	%eax, %ecx
	movl	%edx, %eax
	sarl	$3, %eax
	movslq	%eax, %rsi
	imulq	%r9, %rsi
	movq	%rsi, %rax
	shrq	$63, %rax
	addq	%rsi, %rax
	shrq	%rax
	addl	%ecx, %eax
	addl	$-8, %edx
	cmpl	%edx, %r8d
	jge	 .L2
	addl	$-1, %edi
	imull	%edi, %r8d
	movl	%r8d, %ecx
	shrl	$31, %ecx
	addl	%r8d, %ecx
	sarl	%ecx
	addl	%ecx, %eax
	retq
.L1:
	leal	-3(%rdi), %eax
	movl	%eax, %ecx
	leal	-4(%rdi), %edx
	imulq	%rcx, %rdx
	shrq	%rdx
	addl	%edi, %edx
	addl	%edi, %eax
	addl	%edx, %eax
	addl	$-3, %eax
.L0:
	retq