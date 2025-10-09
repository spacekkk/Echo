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
.L4:
	retq
.L0:
	movl	$1, %eax
	retq
.L1:
	leal	-8(%rsi), %r8d
	movl	$1, %eax
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L3:
	movl	(%rdi,%rdx,4), %r9d
	movl	4(%rdi,%rdx,4), %r10d
	imulq	%r9, %r10
	movl	8(%rdi,%rdx,4), %r9d
	movl	12(%rdi,%rdx,4), %r11d
	imulq	%r9, %r11
	imulq	%r10, %r11
	movl	16(%rdi,%rdx,4), %r9d
	movl	20(%rdi,%rdx,4), %r10d
	imulq	%r9, %r10
	movl	24(%rdi,%rdx,4), %ecx
	imulq	%r10, %rcx
	imulq	%r11, %rcx
	movl	28(%rdi,%rdx,4), %r9d
	imulq	%rcx, %r9
	imulq	%r9, %rax
	imulq	%r9, %rax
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
	movl	%esi, %edx
	andl	$3, %edx
	je	 .L5
	nop
.L6:
	movl	(%rdi,%rcx,4), %r9d
	imulq	%r9, %rax
	imulq	%r9, %rax
	addq	$1, %rcx
	addl	$-1, %edx
	jne	 .L6
.L5:
	cmpl	$3, %r8d
	jb	 .L4
	nop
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
	jmp	 .L4