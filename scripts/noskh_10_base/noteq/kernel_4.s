noteq:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r8
	andq	$-8, %r8
	je	 .L1
	movl	$15, %r9d
	jmp	 .L2
	nop
.L3:
	leaq	16(%r9), %rax
	addq	$1, %r9
	cmpq	%r8, %r9
	movq	%rax, %r9
	jae	 .L1
.L2:
	leaq	-15(%r9), %rax
	cmpq	%rdx, %rax
	jae	 .L3
	movl	-60(%rdi,%r9,4), %ecx
	movl	$1, %eax
	cmpl	-60(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-14(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-56(%rdi,%r9,4), %ecx
	cmpl	-56(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-13(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-52(%rdi,%r9,4), %ecx
	cmpl	-52(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-12(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-48(%rdi,%r9,4), %ecx
	cmpl	-48(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-11(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-44(%rdi,%r9,4), %ecx
	cmpl	-44(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-10(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-40(%rdi,%r9,4), %ecx
	cmpl	-40(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-9(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-36(%rdi,%r9,4), %ecx
	cmpl	-36(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-8(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-32(%rdi,%r9,4), %ecx
	cmpl	-32(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-7(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-28(%rdi,%r9,4), %ecx
	cmpl	-28(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-6(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-24(%rdi,%r9,4), %ecx
	cmpl	-24(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-5(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-20(%rdi,%r9,4), %ecx
	cmpl	-20(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-4(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-16(%rdi,%r9,4), %ecx
	cmpl	-16(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-3(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-12(%rdi,%r9,4), %ecx
	cmpl	-12(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-2(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-8(%rdi,%r9,4), %ecx
	cmpl	-8(%rsi,%r9,4), %ecx
	jne	 .L4
	leaq	-1(%r9), %rcx
	cmpq	%rdx, %rcx
	jae	 .L3
	movl	-4(%rdi,%r9,4), %ecx
	cmpl	-4(%rsi,%r9,4), %ecx
	jne	 .L4
	cmpq	%rdx, %r9
	jae	 .L3
	movl	(%rdi,%r9,4), %ecx
	cmpl	(%rsi,%r9,4), %ecx
	je	 .L3
	jmp	 .L4
.L1:
	cmpq	%rdx, %r8
	jae	 .L0
	nop
.L6:
	movl	(%rdi,%r8,4), %eax
	cmpl	(%rsi,%r8,4), %eax
	jne	 .L5
	addq	$1, %r8
	cmpq	%rdx, %r8
	jb	 .L6
.L0:
	xorl	%eax, %eax
	retq
.L5:
	movl	$1, %eax
.L4:
	retq