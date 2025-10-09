dag_src:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r8
	xorl	%eax, %eax
	andq	$-8, %r8
	jne	 .L1
.L4:
	xorl	%r8d, %r8d
	cmpq	%rdx, %rax
	jb	 .L2
	jmp	 .L3
	nopw	(%rax,%rax)
.L5:
	cmpq	%r8, %rax
	jae	 .L4
.L1:
	movq	%rax, %r9
	addq	$8, %rax
	movslq	%r9d, %rcx
	cmpq	%rcx, %rax
	jbe	 .L5
	movslq	%r9d, %rcx
	nopw	(%rax,%rax)
.L7:
	cmpl	$0, (%rdi,%rcx,4)
	je	 .L6
	addq	$1, %rcx
	cmpq	%rcx, %rax
	ja	 .L7
	jmp	 .L5
.L0:
	xorl	%eax, %eax
	retq
.L6:
	movl	$1, %r8d
	movq	%r9, %rax
	cmpq	%rdx, %rax
	jae	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	cmpl	$0, (%rdi,%rax,4)
	je	 .L8
	addq	$1, %rax
	cmpq	%rax, %rdx
	jne	 .L2
	jmp	 .L3
.L8:
	movl	$1, %r8d
.L3:
	cmpq	$2, %rdx
	movl	$1, %r10d
	cmovaeq	%rdx, %r10
	cmpq	$8, %r10
	jb	 .L9
	leaq	(%rdi,%r10,4), %rax
	cmpq	%rsi, %rax
	jbe	 .L10
	leaq	(%rsi,%r10,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L10
.L9:
	xorl	%edx, %edx
.L20:
	movq	%rdx, %r9
	notq	%r9
	addq	%r10, %r9
	movq	%r10, %rcx
	andq	$3, %rcx
	je	 .L11
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L12:
	movl	(%rdi,%rdx,4), %eax
	movl	%eax, (%rsi,%rdx,4)
	addq	$1, %rdx
	addq	$-1, %rcx
	jne	 .L12
.L11:
	cmpq	$3, %r9
	jb	 .L13
	nopw	(%rax,%rax)
.L14:
	movl	(%rdi,%rdx,4), %eax
	movl	%eax, (%rsi,%rdx,4)
	movl	4(%rdi,%rdx,4), %eax
	movl	%eax, 4(%rsi,%rdx,4)
	movl	8(%rdi,%rdx,4), %eax
	movl	%eax, 8(%rsi,%rdx,4)
	movl	12(%rdi,%rdx,4), %eax
	movl	%eax, 12(%rsi,%rdx,4)
	addq	$4, %rdx
	cmpq	%rdx, %r10
	jne	 .L14
	jmp	 .L13
.L10:
	movq	%r10, %rdx
	andq	$-8, %rdx
	leaq	-8(%rdx), %rax
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	movl	%ecx, %r9d
	andl	$3, %r9d
	cmpq	$24, %rax
	jae	 .L15
	xorl	%eax, %eax
	jmp	 .L16
.L15:
	andq	$-4, %rcx
	xorl	%eax, %eax
	nopl	(%rax)
.L17:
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
	addq	$-4, %rcx
	jne	 .L17
.L16:
	testq	%r9, %r9
	je	 .L18
	leaq	(%rsi,%rax,4), %r11
	addq	$16, %r11
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r9
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L19:
	movups	-16(%rax,%rcx), %xmm0
	movups	(%rax,%rcx), %xmm1
	movups	%xmm0, -16(%r11,%rcx)
	movups	%xmm1, (%r11,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %r9
	jne	 .L19
.L18:
	cmpq	%rdx, %r10
	jne	 .L20
.L13:
	xorl	%eax, %eax
	testl	%r8d, %r8d
	sete	%al
	retq