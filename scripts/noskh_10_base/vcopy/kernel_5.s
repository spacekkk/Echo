vcopy:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %r9d
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rsi
	jae	 .L2
	cmpq	%rdi, %rax
	ja	 .L3
.L2:
	cmpq	%rsi, %rdi
	jae	 .L4
	leaq	(%rdi,%r9,4), %rcx
	cmpq	%rsi, %rcx
	jbe	 .L4
.L3:
	cmpl	$8, %edx
	jb	 .L5
	leaq	(%rdi,%r9,4), %rcx
	cmpq	%rsi, %rcx
	jbe	 .L6
	cmpq	%rdi, %rax
	jbe	 .L6
.L5:
	xorl	%ecx, %ecx
.L29:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L7
	nopw	(%rax,%rax)
.L8:
	movl	(%rdi,%rcx,4), %eax
	movl	%eax, (%rsi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L8
.L7:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L9:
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
	jne	 .L9
	jmp	 .L0
.L4:
	movl	%edx, %eax
	andl	$-8, %eax
	je	 .L10
	movl	%eax, %r8d
	xorl	%ecx, %ecx
	nopl	(%rax)
.L11:
	movl	(%rdi,%rcx,4), %eax
	movl	%eax, (%rsi,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	%eax, 4(%rsi,%rcx,4)
	movl	8(%rdi,%rcx,4), %eax
	movl	%eax, 8(%rsi,%rcx,4)
	movl	12(%rdi,%rcx,4), %eax
	movl	%eax, 12(%rsi,%rcx,4)
	movl	16(%rdi,%rcx,4), %eax
	movl	%eax, 16(%rsi,%rcx,4)
	movl	20(%rdi,%rcx,4), %eax
	movl	%eax, 20(%rsi,%rcx,4)
	movl	24(%rdi,%rcx,4), %eax
	movl	%eax, 24(%rsi,%rcx,4)
	movl	28(%rdi,%rcx,4), %eax
	movl	%eax, 28(%rsi,%rcx,4)
	addq	$8, %rcx
	cmpq	%r8, %rcx
	jb	 .L11
	andl	$7, %edx
	jne	 .L12
	jmp	 .L0
.L6:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r8d
	andl	$3, %r8d
	cmpq	$24, %rax
	jae	 .L13
	xorl	%eax, %eax
	jmp	 .L14
.L10:
	xorl	%r8d, %r8d
	andl	$7, %edx
	je	 .L0
.L12:
	leaq	(%rdi,%r8,4), %rdi
	leaq	(%rsi,%r8,4), %rsi
.L1:
	movl	%edx, %r9d
	cmpl	$8, %edx
	jb	 .L15
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rax, %rsi
	jae	 .L16
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rax, %rdi
	jae	 .L16
.L15:
	xorl	%ecx, %ecx
.L25:
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L17
.L18:
	movl	(%rdi,%rcx,4), %eax
	movl	%eax, (%rsi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L18
.L17:
	cmpq	$3, %r8
	jb	 .L0
	nopw	(%rax,%rax)
.L19:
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
	jne	 .L19
	jmp	 .L0
.L16:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r8d
	andl	$3, %r8d
	cmpq	$24, %rax
	jae	 .L20
	xorl	%eax, %eax
	jmp	 .L21
.L20:
	andq	$-4, %rdx
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L22:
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
	jne	 .L22
.L21:
	testq	%r8, %r8
	je	 .L23
	leaq	(%rsi,%rax,4), %r10
	addq	$16, %r10
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L24:
	movups	-16(%rax,%rdx), %xmm0
	movups	(%rax,%rdx), %xmm1
	movups	%xmm0, -16(%r10,%rdx)
	movups	%xmm1, (%r10,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	 .L24
.L23:
	cmpq	%r9, %rcx
	je	 .L0
	jmp	 .L25
.L13:
	andq	$-4, %rdx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L26:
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
	jne	 .L26
.L14:
	testq	%r8, %r8
	je	 .L27
	leaq	(%rsi,%rax,4), %r10
	addq	$16, %r10
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L28:
	movups	-16(%rax,%rdx), %xmm0
	movups	(%rax,%rdx), %xmm1
	movups	%xmm0, -16(%r10,%rdx)
	movups	%xmm1, (%r10,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	 .L28
.L27:
	cmpq	%r9, %rcx
	jne	 .L29
.L0:
	retq