sum_of_squares:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jae	 .L1
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	cmpl	%esi, %r8d
	jl	 .L2
.L4:
	retq
.L0:
	xorl	%eax, %eax
	retq
.L1:
	leal	-8(%rsi), %r8d
	xorl	%edx, %edx
	xorl	%eax, %eax
	nop
.L3:
	movl	(%rdi,%rdx,4), %ecx
	movl	4(%rdi,%rdx,4), %r9d
	imulq	%rcx, %rcx
	addq	%rax, %rcx
	imulq	%r9, %r9
	addq	%rcx, %r9
	movl	8(%rdi,%rdx,4), %eax
	imulq	%rax, %rax
	addq	%r9, %rax
	movl	12(%rdi,%rdx,4), %ecx
	imulq	%rcx, %rcx
	addq	%rax, %rcx
	movl	16(%rdi,%rdx,4), %eax
	imulq	%rax, %rax
	addq	%rcx, %rax
	movl	20(%rdi,%rdx,4), %ecx
	imulq	%rcx, %rcx
	addq	%rax, %rcx
	movl	24(%rdi,%rdx,4), %r9d
	imulq	%r9, %r9
	addq	%rcx, %r9
	movl	28(%rdi,%rdx,4), %eax
	imulq	%rax, %rax
	addq	%r9, %rax
	addq	$8, %rdx
	cmpq	%r8, %rdx
	jbe	 .L3
	movl	%esi, %r8d
	andl	$-8, %r8d
	cmpl	%esi, %r8d
	jge	 .L4
.L2:
	movl	%r8d, %ecx
	notl	%r8d
	addl	%esi, %r8d
	movl	%esi, %r9d
	andl	$3, %r9d
	je	 .L5
.L6:
	movl	(%rdi,%rcx,4), %edx
	imulq	%rdx, %rdx
	addq	%rdx, %rax
	addq	$1, %rcx
	addl	$-1, %r9d
	jne	 .L6
.L5:
	cmpl	$3, %r8d
	jb	 .L4
	nop
.L7:
	movl	(%rdi,%rcx,4), %edx
	movl	4(%rdi,%rcx,4), %r8d
	imulq	%rdx, %rdx
	addq	%rax, %rdx
	imulq	%r8, %r8
	addq	%rdx, %r8
	movl	8(%rdi,%rcx,4), %edx
	imulq	%rdx, %rdx
	addq	%r8, %rdx
	movl	12(%rdi,%rcx,4), %eax
	imulq	%rax, %rax
	addq	%rdx, %rax
	addq	$4, %rcx
	cmpl	%esi, %ecx
	jl	 .L7
	jmp	 .L4