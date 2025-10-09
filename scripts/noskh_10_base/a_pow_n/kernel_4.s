a_pow_n:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%edi, %eax
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %r8d
	andl	$-8, %r8d
	je	 .L2
	movl	%eax, %r9d
	movq	%r9, %rax
	imulq	%r9, %rax
	imulq	%r9, %rax
	movq	%rax, %rcx
	imulq	%r9, %rcx
	imulq	%rax, %rcx
	imulq	%rcx, %r9
	xorl	%edx, %edx
	movl	$1, %eax
	movl	$1, %edi
	nopl	(%rax)
.L3:
	imulq	%r9, %rax
	imulq	%rcx, %rdi
	addl	$8, %edx
	cmpl	%r8d, %edx
	jl	 .L3
	jmp	 .L4
.L0:
	movl	$1, %eax
	retq
.L2:
	movl	$1, %edi
	movl	$1, %eax
.L4:
	imull	%edi, %edi
	imull	%edi, %eax
.L1:
	movl	%esi, %ecx
	andl	$7, %ecx
	je	 .L5
	imull	%eax, %eax
	cmpl	$2, %ecx
	jb	 .L5
	imull	%eax, %eax
	leal	-3(%rcx), %edx
	cmpl	$-3, %edx
	ja	 .L5
	imull	%eax, %eax
	andl	$6, %esi
	cmpl	$2, %esi
	je	 .L5
	imull	%eax, %eax
	leal	-5(%rcx), %edx
	cmpl	$-3, %edx
	ja	 .L5
	imull	%eax, %eax
	cmpl	$4, %esi
	je	 .L5
	imull	%eax, %eax
	addl	$-7, %ecx
	movl	%eax, %edx
	imull	%eax, %edx
	cmpl	$-2, %ecx
	cmovael	%eax, %edx
	movl	%edx, %eax
.L5:
	retq