vcopy:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L2
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L2
.L1:
	cmpl	$8, %edx
	jb	 .L3
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L4
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L4
.L3:
	xorl	%ecx, %ecx
.L14:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L5
	nopl	(%rax)
.L6:
	movl	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L6
.L5:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L7:
	movl	(%rsi,%rcx,4), %eax
	movl	%eax, (%rdi,%rcx,4)
	movl	4(%rsi,%rcx,4), %eax
	movl	%eax, 4(%rdi,%rcx,4)
	movl	8(%rsi,%rcx,4), %eax
	movl	%eax, 8(%rdi,%rcx,4)
	movl	12(%rsi,%rcx,4), %eax
	movl	%eax, 12(%rdi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r9
	jne	 .L7
	jmp	 .L0
.L2:
	movl	%edx, %r8d
	andl	$7, %r8d
	shrl	$3, %edx
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L8:
	movl	(%rsi,%rcx), %eax
	movl	%eax, (%rdi,%rcx)
	movl	4(%rsi,%rcx), %eax
	movl	%eax, 4(%rdi,%rcx)
	movl	8(%rsi,%rcx), %eax
	movl	%eax, 8(%rdi,%rcx)
	movl	12(%rsi,%rcx), %eax
	movl	%eax, 12(%rdi,%rcx)
	movl	16(%rsi,%rcx), %eax
	movl	%eax, 16(%rdi,%rcx)
	movl	20(%rsi,%rcx), %eax
	movl	%eax, 20(%rdi,%rcx)
	movl	24(%rsi,%rcx), %eax
	movl	%eax, 24(%rdi,%rcx)
	movl	28(%rsi,%rcx), %eax
	movl	%eax, 28(%rdi,%rcx)
	addq	$32, %rcx
	addl	$-1, %edx
	jne	 .L8
	testl	%r8d, %r8d
	je	 .L0
	movl	(%rsi,%rcx), %eax
	movl	%eax, (%rdi,%rcx)
	cmpl	$1, %r8d
	je	 .L0
	movl	4(%rsi,%rcx), %eax
	movl	%eax, 4(%rdi,%rcx)
	cmpl	$2, %r8d
	je	 .L0
	movl	8(%rsi,%rcx), %eax
	movl	%eax, 8(%rdi,%rcx)
	cmpl	$3, %r8d
	je	 .L0
	movl	12(%rsi,%rcx), %eax
	movl	%eax, 12(%rdi,%rcx)
	cmpl	$4, %r8d
	je	 .L0
	movl	16(%rsi,%rcx), %eax
	movl	%eax, 16(%rdi,%rcx)
	cmpl	$5, %r8d
	je	 .L0
	movl	20(%rsi,%rcx), %eax
	movl	%eax, 20(%rdi,%rcx)
	cmpl	$6, %r8d
	je	 .L0
	movl	24(%rsi,%rcx), %eax
	movl	%eax, 24(%rdi,%rcx)
	retq
.L4:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r8d
	andl	$3, %r8d
	cmpq	$24, %rax
	jae	 .L9
	xorl	%eax, %eax
	jmp	 .L10
.L9:
	andq	$-4, %rdx
	xorl	%eax, %eax
	nop
.L11:
	movups	(%rsi,%rax,4), %xmm0
	movups	16(%rsi,%rax,4), %xmm1
	movups	%xmm0, (%rdi,%rax,4)
	movups	%xmm1, 16(%rdi,%rax,4)
	movups	32(%rsi,%rax,4), %xmm0
	movups	48(%rsi,%rax,4), %xmm1
	movups	%xmm0, 32(%rdi,%rax,4)
	movups	%xmm1, 48(%rdi,%rax,4)
	movups	64(%rsi,%rax,4), %xmm0
	movups	80(%rsi,%rax,4), %xmm1
	movups	%xmm0, 64(%rdi,%rax,4)
	movups	%xmm1, 80(%rdi,%rax,4)
	movups	96(%rsi,%rax,4), %xmm0
	movups	112(%rsi,%rax,4), %xmm1
	movups	%xmm0, 96(%rdi,%rax,4)
	movups	%xmm1, 112(%rdi,%rax,4)
	addq	$32, %rax
	addq	$-4, %rdx
	jne	 .L11
.L10:
	testq	%r8, %r8
	je	 .L12
	leaq	(%rdi,%rax,4), %r10
	addq	$16, %r10
	leaq	(%rsi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L13:
	movups	-16(%rax,%rdx), %xmm0
	movups	(%rax,%rdx), %xmm1
	movups	%xmm0, -16(%r10,%rdx)
	movups	%xmm1, (%r10,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	 .L13
.L12:
	cmpq	%r9, %rcx
	jne	 .L14
.L0:
	retq