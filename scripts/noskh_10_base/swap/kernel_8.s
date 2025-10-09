swap:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %eax
	leaq	(%rdi,%rax,4), %rcx
	cmpq	%rsi, %rcx
	jbe	 .L1
	leaq	(%rsi,%rax,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L1
	movl	%edx, %r8d
	shrl	$3, %r8d
	shlq	$5, %r8
	xorl	%ecx, %ecx
	nopw	(%rax,%rax)
.L2:
	movl	(%rdi,%rcx), %r9d
	movl	(%rsi,%rcx), %eax
	movl	%eax, (%rdi,%rcx)
	movl	%r9d, (%rsi,%rcx)
	movl	4(%rdi,%rcx), %r9d
	movl	4(%rsi,%rcx), %eax
	movl	%eax, 4(%rdi,%rcx)
	movl	%r9d, 4(%rsi,%rcx)
	movl	8(%rdi,%rcx), %r9d
	movl	8(%rsi,%rcx), %eax
	movl	%eax, 8(%rdi,%rcx)
	movl	%r9d, 8(%rsi,%rcx)
	movl	12(%rdi,%rcx), %r9d
	movl	12(%rsi,%rcx), %eax
	movl	%eax, 12(%rdi,%rcx)
	movl	%r9d, 12(%rsi,%rcx)
	movl	16(%rdi,%rcx), %r9d
	movl	16(%rsi,%rcx), %eax
	movl	%eax, 16(%rdi,%rcx)
	movl	%r9d, 16(%rsi,%rcx)
	movl	20(%rdi,%rcx), %r9d
	movl	20(%rsi,%rcx), %eax
	movl	%eax, 20(%rdi,%rcx)
	movl	%r9d, 20(%rsi,%rcx)
	movl	24(%rdi,%rcx), %r9d
	movl	24(%rsi,%rcx), %eax
	movl	%eax, 24(%rdi,%rcx)
	movl	%r9d, 24(%rsi,%rcx)
	movl	28(%rdi,%rcx), %r9d
	movl	28(%rsi,%rcx), %eax
	movl	%eax, 28(%rdi,%rcx)
	movl	%r9d, 28(%rsi,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %r8
	jne	 .L2
	leal	7(%rdx), %ecx
	testl	%edx, %edx
	cmovnsl	%edx, %ecx
	andl	$-8, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	testl	%eax, %eax
	jle	 .L0
	andl	$-8, %edx
	leaq	(%rdi,%rdx,4), %rdi
	leaq	(%rsi,%rdx,4), %rsi
	movl	%eax, %r9d
	cmpl	$8, %eax
	jae	 .L3
	jmp	 .L4
.L1:
	movl	%edx, %eax
	movl	%eax, %r9d
	cmpl	$8, %eax
	jb	 .L4
.L3:
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rax, %rdi
	jae	 .L5
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rax, %rsi
	jae	 .L5
.L4:
	xorl	%ecx, %ecx
.L11:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L6
	movl	(%rdi,%rcx,4), %r8d
	movl	(%rsi,%rcx,4), %edx
	movl	%edx, (%rdi,%rcx,4)
	movl	%r8d, (%rsi,%rcx,4)
	orq	$1, %rcx
.L6:
	addq	%r9, %rax
	je	 .L0
	nopw	(%rax,%rax)
.L7:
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
	jne	 .L7
	jmp	 .L0
.L5:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L8
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L9:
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
	jne	 .L9
	testb	$1, %r8b
	je	 .L10
.L12:
	movups	(%rdi,%rdx,4), %xmm0
	movups	16(%rdi,%rdx,4), %xmm1
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
	movups	%xmm0, (%rsi,%rdx,4)
	movups	%xmm1, 16(%rsi,%rdx,4)
.L10:
	cmpq	%r9, %rcx
	jne	 .L11
.L0:
	retq
.L8:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L12
	jmp	 .L10