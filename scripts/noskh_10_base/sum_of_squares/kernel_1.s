sum_of_squares:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %r8d
	xorl	%r9d, %r9d
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L2:
	movl	(%rdi,%r9,4), %ecx
	movl	4(%rdi,%r9,4), %edx
	imulq	%rcx, %rcx
	addq	%rax, %rcx
	imulq	%rdx, %rdx
	addq	%rcx, %rdx
	movl	8(%rdi,%r9,4), %eax
	imulq	%rax, %rax
	addq	%rdx, %rax
	movl	12(%rdi,%r9,4), %ecx
	imulq	%rcx, %rcx
	addq	%rax, %rcx
	movl	16(%rdi,%r9,4), %eax
	imulq	%rax, %rax
	addq	%rcx, %rax
	movl	20(%rdi,%r9,4), %ecx
	imulq	%rcx, %rcx
	addq	%rax, %rcx
	movl	24(%rdi,%r9,4), %edx
	imulq	%rdx, %rdx
	addq	%rcx, %rdx
	movl	28(%rdi,%r9,4), %eax
	imulq	%rax, %rax
	addq	%rdx, %rax
	addq	$8, %r9
	cmpq	%r8, %r9
	jb	 .L2
	cmpl	%esi, %r9d
	jl	 .L3
.L4:
	retq
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	cmpl	%esi, %r9d
	jge	 .L4
.L3:
	movl	%r9d, %ecx
	movl	%esi, %r8d
	subl	%r9d, %esi
	movq	%rcx, %r9
	notq	%r9
	addq	%r8, %r9
	andq	$3, %rsi
	je	 .L5
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movl	(%rdi,%rcx,4), %edx
	imulq	%rdx, %rdx
	addq	%rdx, %rax
	addq	$1, %rcx
	addq	$-1, %rsi
	jne	 .L6
.L5:
	cmpq	$3, %r9
	jb	 .L4
	nopw	(%rax,%rax)
.L7:
	movl	(%rdi,%rcx,4), %edx
	movl	4(%rdi,%rcx,4), %esi
	imulq	%rdx, %rdx
	addq	%rax, %rdx
	imulq	%rsi, %rsi
	addq	%rdx, %rsi
	movl	8(%rdi,%rcx,4), %edx
	imulq	%rdx, %rdx
	addq	%rsi, %rdx
	movl	12(%rdi,%rcx,4), %eax
	imulq	%rax, %rax
	addq	%rdx, %rax
	addq	$4, %rcx
	cmpq	%rcx, %r8
	jne	 .L7
	jmp	 .L4