mem_cpy:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rsi,%r9), %rax
	cmpq	%rdi, %rax
	jbe	 .L2
	leaq	(%rdi,%r9), %rax
	cmpq	%rsi, %rax
	jbe	 .L2
.L1:
	xorl	%ecx, %ecx
.L13:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L3
nopw	%cs:(%rax,%rax)
.L4:
	movzbl	(%rsi,%rcx), %eax
	movb	%al, (%rdi,%rcx)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L4
.L3:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L5:
	movzbl	(%rsi,%rcx), %eax
	movb	%al, (%rdi,%rcx)
	movzbl	1(%rsi,%rcx), %eax
	movb	%al, 1(%rdi,%rcx)
	movzbl	2(%rsi,%rcx), %eax
	movb	%al, 2(%rdi,%rcx)
	movzbl	3(%rsi,%rcx), %eax
	movb	%al, 3(%rdi,%rcx)
	addq	$4, %rcx
	cmpq	%rcx, %r9
	jne	 .L5
.L0:
	retq
.L2:
	cmpl	$32, %edx
	jae	 .L6
	xorl	%ecx, %ecx
	jmp	 .L7
.L6:
	movl	%r9d, %ecx
	andl	$-32, %ecx
	leaq	-32(%rcx), %rax
	movq	%rax, %rdx
	shrq	$5, %rdx
	addq	$1, %rdx
	movl	%edx, %r8d
	andl	$3, %r8d
	cmpq	$96, %rax
	jae	 .L8
	xorl	%eax, %eax
	jmp	 .L9
.L8:
	andq	$-4, %rdx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
.L10:
	movups	(%rsi,%rax), %xmm0
	movups	16(%rsi,%rax), %xmm1
	movups	%xmm0, (%rdi,%rax)
	movups	%xmm1, 16(%rdi,%rax)
	movups	32(%rsi,%rax), %xmm0
	movups	48(%rsi,%rax), %xmm1
	movups	%xmm0, 32(%rdi,%rax)
	movups	%xmm1, 48(%rdi,%rax)
	movups	64(%rsi,%rax), %xmm0
	movups	80(%rsi,%rax), %xmm1
	movups	%xmm0, 64(%rdi,%rax)
	movups	%xmm1, 80(%rdi,%rax)
	movups	96(%rsi,%rax), %xmm0
	movups	112(%rsi,%rax), %xmm1
	movups	%xmm0, 96(%rdi,%rax)
	movups	%xmm1, 112(%rdi,%rax)
	subq	$-128, %rax
	addq	$-4, %rdx
	jne	 .L10
.L9:
	testq	%r8, %r8
	je	 .L11
	leaq	(%rdi,%rax), %r10
	addq	$16, %r10
	addq	%rsi, %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L12:
	movups	-16(%rax,%rdx), %xmm0
	movups	(%rax,%rdx), %xmm1
	movups	%xmm0, -16(%r10,%rdx)
	movups	%xmm1, (%r10,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	 .L12
.L11:
	cmpq	%r9, %rcx
	je	 .L0
	testb	$24, %r9b
	je	 .L13
.L7:
	movq	%rcx, %rax
	movl	%r9d, %ecx
	andl	$-8, %ecx
	nopl	(%rax)
.L14:
	movq	(%rsi,%rax), %rdx
	movq	%rdx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	 .L14
	cmpq	%r9, %rcx
	je	 .L0
	jmp	 .L13