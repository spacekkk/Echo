swap:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r9d
	cmpl	$8, %edx
	jae	 .L1
.L6:
	cmpl	$8, %edx
	jb	 .L2
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L3
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L3
.L2:
	xorl	%ecx, %ecx
.L15:
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %r9b
	je	 .L4
	movl	(%rdi,%rcx,4), %r8d
	movl	(%rsi,%rcx,4), %edx
	movl	%edx, (%rdi,%rcx,4)
	movl	%r8d, (%rsi,%rcx,4)
	orq	$1, %rcx
.L4:
	addq	%r9, %rax
	je	 .L0
	nopl	(%rax,%rax)
.L5:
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
	jne	 .L5
	jmp	 .L0
.L1:
	leaq	(%rdi,%r9,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L6
	leaq	(%rsi,%r9,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L6
	movl	%edx, %r8d
	shrl	%r8d
	cmpl	$8, %edx
	jb	 .L7
	leaq	(%rsi,%r8,8), %rax
	cmpq	%rdi, %rax
	jbe	 .L8
	leaq	(%rdi,%r8,8), %rax
	cmpq	%rsi, %rax
	jbe	 .L8
.L7:
	xorl	%ecx, %ecx
.L21:
	movq	%rcx, %r10
	notq	%r10
	testb	$1, %r8b
	je	 .L9
	movq	(%rdi,%rcx,8), %r9
	movq	(%rsi,%rcx,8), %rax
	movq	%rax, (%rdi,%rcx,8)
	movq	%r9, (%rsi,%rcx,8)
	orq	$1, %rcx
.L9:
	addq	%r8, %r10
	je	 .L10
nopw	%cs:(%rax,%rax)
	nop
.L11:
	movq	(%rdi,%rcx,8), %r9
	movq	(%rsi,%rcx,8), %rax
	movq	%rax, (%rdi,%rcx,8)
	movq	%r9, (%rsi,%rcx,8)
	movq	8(%rdi,%rcx,8), %r9
	movq	8(%rsi,%rcx,8), %rax
	movq	%rax, 8(%rdi,%rcx,8)
	movq	%r9, 8(%rsi,%rcx,8)
	addq	$2, %rcx
	cmpq	%rcx, %r8
	jne	 .L11
	jmp	 .L10
.L3:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L12
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
	nopl	(%rax)
.L13:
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
	jne	 .L13
	testb	$1, %r8b
	je	 .L14
.L16:
	movups	(%rdi,%rdx,4), %xmm0
	movups	16(%rdi,%rdx,4), %xmm1
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
	movups	%xmm0, (%rsi,%rdx,4)
	movups	%xmm1, 16(%rsi,%rdx,4)
.L14:
	cmpq	%r9, %rcx
	je	 .L0
	jmp	 .L15
.L12:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L16
	jmp	 .L14
.L8:
	movl	%r8d, %ecx
	andl	$-4, %ecx
	leaq	-4(%rcx), %rax
	movq	%rax, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L17
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L18:
	movups	(%rdi,%rax,8), %xmm0
	movups	16(%rdi,%rax,8), %xmm1
	movups	(%rsi,%rax,8), %xmm2
	movups	16(%rsi,%rax,8), %xmm3
	movups	%xmm2, (%rdi,%rax,8)
	movups	%xmm3, 16(%rdi,%rax,8)
	movups	%xmm0, (%rsi,%rax,8)
	movups	%xmm1, 16(%rsi,%rax,8)
	movups	32(%rdi,%rax,8), %xmm0
	movups	48(%rdi,%rax,8), %xmm1
	movups	32(%rsi,%rax,8), %xmm2
	movups	48(%rsi,%rax,8), %xmm3
	movups	%xmm2, 32(%rdi,%rax,8)
	movups	%xmm3, 48(%rdi,%rax,8)
	movups	%xmm0, 32(%rsi,%rax,8)
	movups	%xmm1, 48(%rsi,%rax,8)
	addq	$8, %rax
	addq	$-2, %r10
	jne	 .L18
	jmp	 .L19
.L17:
	xorl	%eax, %eax
.L19:
	testb	$1, %r9b
	je	 .L20
	movups	(%rdi,%rax,8), %xmm0
	movups	16(%rdi,%rax,8), %xmm1
	movups	(%rsi,%rax,8), %xmm2
	movups	16(%rsi,%rax,8), %xmm3
	movups	%xmm2, (%rdi,%rax,8)
	movups	%xmm3, 16(%rdi,%rax,8)
	movups	%xmm0, (%rsi,%rax,8)
	movups	%xmm1, 16(%rsi,%rax,8)
.L20:
	cmpq	%r8, %rcx
	jne	 .L21
.L10:
	testb	$1, %dl
	jne	 .L22
.L0:
	retq
.L22:
	andl	$-2, %edx
	movl	(%rdi,%rdx,4), %eax
	movl	(%rsi,%rdx,4), %ecx
	movl	%ecx, (%rdi,%rdx,4)
	movl	%eax, (%rsi,%rdx,4)
	retq