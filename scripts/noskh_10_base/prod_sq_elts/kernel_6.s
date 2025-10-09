prod_sq_elts:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jae	 .L1
	xorl	%r8d, %r8d
	movl	$1, %eax
	cmpl	%esi, %r8d
	jl	 .L2
	jmp	 .L3
.L0:
	movl	$1, %eax
	retq
.L1:
	leal	-8(%rsi), %r8d
	movl	$1, %eax
	xorl	%edx, %edx
.L4:
	movl	(%rdi,%rdx,4), %r9d
	movl	4(%rdi,%rdx,4), %r10d
	imulq	%r9, %rax
	imulq	%r10, %r9
	imulq	%rax, %r9
	movl	8(%rdi,%rdx,4), %eax
	imulq	%rax, %r10
	imulq	%rax, %r10
	imulq	%r9, %r10
	movl	12(%rdi,%rdx,4), %ecx
	imulq	%rcx, %rcx
	movl	16(%rdi,%rdx,4), %eax
	imulq	%rax, %rcx
	imulq	%rax, %rcx
	imulq	%r10, %rcx
	movl	20(%rdi,%rdx,4), %eax
	imulq	%rax, %rax
	movl	24(%rdi,%rdx,4), %r9d
	imulq	%r9, %rax
	imulq	%r9, %rax
	movl	28(%rdi,%rdx,4), %r9d
	imulq	%r9, %rax
	imulq	%rcx, %rax
	imulq	%r9, %rax
	addq	$8, %rdx
	cmpq	%r8, %rdx
	jbe	 .L4
	movl	%esi, %r8d
	andl	$-8, %r8d
	cmpl	%esi, %r8d
	jge	 .L3
.L2:
	movl	%r8d, %ecx
	notl	%r8d
	addl	%esi, %r8d
	movl	%esi, %edx
	andl	$3, %edx
	je	 .L5
	nopl	(%rax,%rax)
.L6:
	movl	(%rdi,%rcx,4), %r9d
	imulq	%r9, %rax
	imulq	%r9, %rax
	addq	$1, %rcx
	addl	$-1, %edx
	jne	 .L6
.L5:
	cmpl	$3, %r8d
	jb	 .L3
	nopl	(%rax,%rax)
.L7:
	movl	(%rdi,%rcx,4), %r8d
	movl	4(%rdi,%rcx,4), %edx
	imulq	%r8, %rax
	imulq	%rdx, %r8
	imulq	%rax, %r8
	movl	8(%rdi,%rcx,4), %eax
	imulq	%rax, %rdx
	imulq	%rax, %rdx
	imulq	%r8, %rdx
	movl	12(%rdi,%rcx,4), %eax
	imulq	%rax, %rax
	imulq	%rdx, %rax
	addq	$4, %rcx
	cmpl	%esi, %ecx
	jl	 .L7
.L3:
	retq