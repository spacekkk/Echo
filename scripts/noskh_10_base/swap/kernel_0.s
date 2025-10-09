swap:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jb	 .L1
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L1
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L1
	movl	%edx, %r8d
	andl	$7, %r8d
	movl	%edx, %r9d
	shrl	$3, %r9d
	shlq	$5, %r9
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movl	(%rdi,%rax), %r10d
	movl	(%rsi,%rax), %ecx
	movl	%ecx, (%rdi,%rax)
	movl	%r10d, (%rsi,%rax)
	movl	4(%rdi,%rax), %r10d
	movl	4(%rsi,%rax), %ecx
	movl	%ecx, 4(%rdi,%rax)
	movl	%r10d, 4(%rsi,%rax)
	movl	8(%rdi,%rax), %r10d
	movl	8(%rsi,%rax), %ecx
	movl	%ecx, 8(%rdi,%rax)
	movl	%r10d, 8(%rsi,%rax)
	movl	12(%rdi,%rax), %r10d
	movl	12(%rsi,%rax), %ecx
	movl	%ecx, 12(%rdi,%rax)
	movl	%r10d, 12(%rsi,%rax)
	movl	16(%rdi,%rax), %r10d
	movl	16(%rsi,%rax), %ecx
	movl	%ecx, 16(%rdi,%rax)
	movl	%r10d, 16(%rsi,%rax)
	movl	20(%rdi,%rax), %r10d
	movl	20(%rsi,%rax), %ecx
	movl	%ecx, 20(%rdi,%rax)
	movl	%r10d, 20(%rsi,%rax)
	movl	24(%rdi,%rax), %r10d
	movl	24(%rsi,%rax), %ecx
	movl	%ecx, 24(%rdi,%rax)
	movl	%r10d, 24(%rsi,%rax)
	movl	28(%rdi,%rax), %r10d
	movl	28(%rsi,%rax), %ecx
	movl	%ecx, 28(%rdi,%rax)
	movl	%r10d, 28(%rsi,%rax)
	addq	$32, %rax
	cmpq	%rax, %r9
	jne	 .L2
	testl	%r8d, %r8d
	je	 .L0
	andl	$-8, %edx
	movl	(%rdi,%rdx,4), %eax
	movl	(%rsi,%rdx,4), %ecx
	movl	%ecx, (%rdi,%rdx,4)
	movl	%eax, (%rsi,%rdx,4)
	cmpl	$1, %r8d
	je	 .L0
	movl	4(%rdi,%rdx,4), %eax
	movl	4(%rsi,%rdx,4), %ecx
	movl	%ecx, 4(%rdi,%rdx,4)
	movl	%eax, 4(%rsi,%rdx,4)
	cmpl	$2, %r8d
	je	 .L0
	movl	8(%rdi,%rdx,4), %eax
	movl	8(%rsi,%rdx,4), %ecx
	movl	%ecx, 8(%rdi,%rdx,4)
	movl	%eax, 8(%rsi,%rdx,4)
	cmpl	$3, %r8d
	je	 .L0
	movl	12(%rdi,%rdx,4), %eax
	movl	12(%rsi,%rdx,4), %ecx
	movl	%ecx, 12(%rdi,%rdx,4)
	movl	%eax, 12(%rsi,%rdx,4)
	cmpl	$4, %r8d
	je	 .L0
	movl	16(%rdi,%rdx,4), %eax
	movl	16(%rsi,%rdx,4), %ecx
	movl	%ecx, 16(%rdi,%rdx,4)
	movl	%eax, 16(%rsi,%rdx,4)
	cmpl	$5, %r8d
	je	 .L0
	movl	20(%rdi,%rdx,4), %eax
	movl	20(%rsi,%rdx,4), %ecx
	movl	%ecx, 20(%rdi,%rdx,4)
	movl	%eax, 20(%rsi,%rdx,4)
	cmpl	$6, %r8d
	je	 .L0
	movl	24(%rdi,%rdx,4), %eax
	movl	24(%rsi,%rdx,4), %ecx
	movl	%ecx, 24(%rdi,%rdx,4)
	movl	%eax, 24(%rsi,%rdx,4)
	jmp	 .L0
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
.L10:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L5
	movl	(%rdi,%rcx,4), %r8d
	movl	(%rsi,%rcx,4), %edx
	movl	%edx, (%rdi,%rcx,4)
	movl	%r8d, (%rsi,%rcx,4)
	orq	$1, %rcx
.L5:
	addq	%r9, %rax
	je	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movl	(%rdi,%rcx,4), %eax
	movl	(%rsi,%rcx,4), %edx
	movl	%edx, (%rdi,%rcx,4)
	movl	%eax, (%rsi,%rcx,4)
	movl	4(%rdi,%rcx,4), %eax
	movl	4(%rsi,%rcx,4), %edx
	movl	%edx, 4(%rdi,%rcx,4)
	movl	%eax, 4(%rsi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r9
	jne	 .L6
	jmp	 .L0
.L4:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L7
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L8:
	movups	(%rdi,%rdx,4), %xmm0
	movups	16(%rdi,%rdx,4), %xmm1
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
	movups	%xmm0, (%rsi,%rdx,4)
	movups	%xmm1, 16(%rsi,%rdx,4)
	movups	32(%rdi,%rdx,4), %xmm0
	movups	48(%rdi,%rdx,4), %xmm1
	movups	32(%rsi,%rdx,4), %xmm2
	movups	48(%rsi,%rdx,4), %xmm3
	movups	%xmm2, 32(%rdi,%rdx,4)
	movups	%xmm3, 48(%rdi,%rdx,4)
	movups	%xmm0, 32(%rsi,%rdx,4)
	movups	%xmm1, 48(%rsi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L8
	testb	$1, %r8b
	je	 .L9
.L11:
	movups	(%rdi,%rdx,4), %xmm0
	movups	16(%rdi,%rdx,4), %xmm1
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
	movups	%xmm0, (%rsi,%rdx,4)
	movups	%xmm1, 16(%rsi,%rdx,4)
.L9:
	cmpq	%r9, %rcx
	jne	 .L10
.L0:
	retq
.L7:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L11
	jmp	 .L9