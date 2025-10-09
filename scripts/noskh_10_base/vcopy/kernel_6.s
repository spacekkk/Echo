vcopy:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L2
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L2
.L1:
	cmpl	$8, %edx
	jb	 .L3
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L4
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L4
.L3:
	xorl	%ecx, %ecx
.L17:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L5
	nopl	(%rax)
.L6:
	movl	(%rdi,%rcx,4), %eax
	movl	%eax, (%rsi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L6
.L5:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L7:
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
	jne	 .L7
	jmp	 .L0
.L2:
	leal	-1(%rdx), %r8d
	andl	$7, %edx
	cmpl	$8, %r8d
	jae	 .L8
	xorl	%r8d, %r8d
	testl	%edx, %edx
	jne	 .L9
	jmp	 .L0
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
	jae	 .L10
	xorl	%eax, %eax
	jmp	 .L11
.L8:
	movl	%r8d, %r10d
	shrl	$3, %r10d
	leaq	-1(%r10), %rax
	movl	%r10d, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	 .L12
	xorl	%ecx, %ecx
	jmp	 .L13
.L10:
	andq	$-4, %rdx
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L14:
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
	jne	 .L14
.L11:
	testq	%r8, %r8
	je	 .L15
	leaq	(%rsi,%rax,4), %r10
	addq	$16, %r10
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L16:
	movups	-16(%rax,%rdx), %xmm0
	movups	(%rax,%rdx), %xmm1
	movups	%xmm0, -16(%r10,%rdx)
	movups	%xmm1, (%r10,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	 .L16
.L15:
	cmpq	%r9, %rcx
	je	 .L0
	jmp	 .L17
.L12:
	andl	$-4, %r10d
	movl	$96, %eax
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
.L18:
	movups	-96(%rdi,%rax), %xmm0
	movups	-80(%rdi,%rax), %xmm1
	movups	%xmm1, -80(%rsi,%rax)
	movups	%xmm0, -96(%rsi,%rax)
	movups	-64(%rdi,%rax), %xmm0
	movups	-48(%rdi,%rax), %xmm1
	movups	%xmm1, -48(%rsi,%rax)
	movups	%xmm0, -64(%rsi,%rax)
	movups	-32(%rdi,%rax), %xmm0
	movups	-16(%rdi,%rax), %xmm1
	movups	%xmm1, -16(%rsi,%rax)
	movups	%xmm0, -32(%rsi,%rax)
	movups	(%rdi,%rax), %xmm0
	movups	16(%rdi,%rax), %xmm1
	movups	%xmm0, (%rsi,%rax)
	movups	%xmm1, 16(%rsi,%rax)
	addq	$4, %rcx
	subq	$-128, %rax
	cmpq	%rcx, %r10
	jne	 .L18
.L13:
	testq	%r9, %r9
	je	 .L19
	shlq	$5, %rcx
	leaq	(%rdi,%rcx), %r10
	addq	%rsi, %rcx
	shlq	$5, %r9
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L20:
	movups	(%r10,%rax), %xmm0
	movups	16(%r10,%rax), %xmm1
	movups	%xmm1, 16(%rcx,%rax)
	movups	%xmm0, (%rcx,%rax)
	addq	$32, %rax
	cmpq	%rax, %r9
	jne	 .L20
.L19:
	andl	$-8, %r8d
	testl	%edx, %edx
	je	 .L0
.L9:
	leaq	(%rdi,%r8,4), %rax
	leaq	(%rsi,%r8,4), %rdi
	shll	$2, %edx
	movq	%rax, %rsi
	jmp	 .L0
.L0:
	retq