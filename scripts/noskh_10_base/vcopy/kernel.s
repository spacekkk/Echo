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
	xorl	%ecx, %ecx
.L11:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L3
nopw	%cs:(%rax,%rax)
.L4:
	movl	(%rdi,%rcx,4), %eax
	movl	%eax, (%rsi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L4
.L3:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L5:
	movl	(%rdi,%rcx,4), %eax
	movl	%eax, (%rsi,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	%eax, 4(%rsi,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	movl	%eax, 8(%rsi,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	movl	%eax, 12(%rsi,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r9
	jne	 .L5
	jmp	 .L0
.L2:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r8d
	andl	$3, %r8d
	cmpq	$24, %rax
	jae	 .L6
	xorl	%eax, %eax
	jmp	 .L7
.L6:
	andq	$-4, %rdx
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L8:
	movups	(%rdi,%rax,4), %xmm0
	movups	16(%rdi,%rax,4), %xmm1
	movups	%xmm0, (%rsi,%rax,4)
	movups	%xmm1, 16(%rsi,%rax,4)
	movups	32(%rdi,%rax,4), %xmm0
	movups	48(%rdi,%rax,4), %xmm1
	movups	%xmm0, 32(%rsi,%rax,4)
	movups	%xmm1, 48(%rsi,%rax,4)
	movups	64(%rdi,%rax,4), %xmm0
	movups	80(%rdi,%rax,4), %xmm1
	movups	%xmm0, 64(%rsi,%rax,4)
	movups	%xmm1, 80(%rsi,%rax,4)
	movups	96(%rdi,%rax,4), %xmm0
	movups	112(%rdi,%rax,4), %xmm1
	movups	%xmm0, 96(%rsi,%rax,4)
	movups	%xmm1, 112(%rsi,%rax,4)
	addq	$32, %rax
	addq	$-4, %rdx
	jne	 .L8
.L7:
	testq	%r8, %r8
	je	 .L9
	leaq	(%rsi,%rax,4), %r10
	addq	$16, %r10
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movups	-16(%rax,%rdx), %xmm0
	movups	(%rax,%rdx), %xmm1
	movups	%xmm0, -16(%r10,%rdx)
	movups	%xmm1, (%r10,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	 .L10
.L9:
	cmpq	%r9, %rcx
	jne	 .L11
.L0:
	retq