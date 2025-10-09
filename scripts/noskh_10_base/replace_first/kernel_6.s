replace_first:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	movl	%esi, %r8d
	andl	$7, %r8d
	cmpq	$8, %rsi
	jb	 .L1
	movq	%rsi, %r10
	shrq	$3, %r10
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-1(%r10), %rax
	movl	%r10d, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	andq	$-4, %r10
	leaq	112(%rdi), %rcx
	xorl	%eax, %eax
	nopl	(%rax)
.L4:
	movdqu	%xmm0, -112(%rcx)
	movdqu	%xmm0, -96(%rcx)
	movdqu	%xmm0, -80(%rcx)
	movdqu	%xmm0, -64(%rcx)
	movdqu	%xmm0, -48(%rcx)
	movdqu	%xmm0, -32(%rcx)
	movdqu	%xmm0, -16(%rcx)
	movdqu	%xmm0, (%rcx)
	addq	$4, %rax
	subq	$-128, %rcx
	cmpq	%rax, %r10
	jne	 .L4
.L3:
	testq	%r9, %r9
	je	 .L1
	shlq	$5, %rax
	addq	%rdi, %rax
	addq	$16, %rax
	shlq	$5, %r9
	xorl	%ecx, %ecx
	nopw	(%rax,%rax)
.L5:
	movdqu	%xmm0, -16(%rax,%rcx)
	movdqu	%xmm0, (%rax,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %r9
	jne	 .L5
.L1:
	testq	%r8, %r8
	je	 .L0
	andq	$-8, %rsi
	movl	%edx, (%rdi,%rsi,4)
	cmpl	$1, %r8d
	je	 .L0
	shlq	$2, %rsi
	movq	%rsi, %rax
	orq	$4, %rax
	movl	%edx, (%rdi,%rax)
	cmpl	$2, %r8d
	je	 .L0
	movq	%rsi, %rax
	orq	$8, %rax
	movl	%edx, (%rdi,%rax)
	cmpl	$3, %r8d
	je	 .L0
	movq	%rsi, %rax
	orq	$12, %rax
	movl	%edx, (%rdi,%rax)
	cmpl	$4, %r8d
	je	 .L0
	movq	%rsi, %rax
	orq	$16, %rax
	movl	%edx, (%rdi,%rax)
	cmpl	$5, %r8d
	je	 .L0
	movq	%rsi, %rax
	orq	$20, %rax
	movl	%edx, (%rdi,%rax)
	cmpl	$6, %r8d
	je	 .L0
	orq	$24, %rsi
	movl	%edx, (%rdi,%rsi)
.L0:
	retq