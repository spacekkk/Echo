triangle_sum:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	$2, %edi
	jb	 .L0
	leal	-2(%rdi), %ecx
	cmpl	$7, %ecx
	ja	 .L1
	testl	%ecx, %ecx
	je	 .L0
	leal	-3(%rdi), %eax
	leal	-4(%rdi), %ecx
	imulq	%rax, %rcx
	shrq	%rcx
	leal	(%rcx,%rdi,2), %eax
	addl	$-5, %eax
	retq
.L1:
	movl	%edi, %edx
	andl	$-8, %edx
	leal	-1(%rdi), %esi
	leal	1(%rdx), %r8d
	imull	%edx, %r8d
	shrl	%r8d
	xorl	%ecx, %ecx
	cmpl	%esi, %edx
	ja	 .L2
	movl	%edx, %ecx
	orl	$1, %ecx
	cmpl	%ecx, %edi
	movl	%ecx, %esi
	cmoval	%edi, %esi
	movl	%edx, %eax
	notl	%eax
	addl	%esi, %eax
	imull	%eax, %ecx
	subl	%edx, %esi
	addl	$-2, %esi
	imulq	%rax, %rsi
	shrq	%rsi
	addl	%edx, %ecx
	addl	%esi, %ecx
.L2:
	addl	%r8d, %ecx
	andl	$7, %edi
	addl	$-1, %edi
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	%edi
	addl	%ecx, %eax
.L0:
	retq