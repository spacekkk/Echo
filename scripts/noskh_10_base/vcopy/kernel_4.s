vcopy:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%ebx, %ebx
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %r8d
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L2:
	movq	%rbx, %rcx
	movl	(%rsi,%rbx,4), %ebx
	movl	%ebx, (%rdi,%rcx,4)
	movl	4(%rsi,%rcx,4), %ebx
	movl	%ebx, 4(%rdi,%rcx,4)
	movl	8(%rsi,%rcx,4), %ebx
	movl	%ebx, 8(%rdi,%rcx,4)
	movl	12(%rsi,%rcx,4), %ebx
	movl	%ebx, 12(%rdi,%rcx,4)
	movl	16(%rsi,%rcx,4), %ebx
	movl	%ebx, 16(%rdi,%rcx,4)
	movl	20(%rsi,%rcx,4), %ebx
	movl	%ebx, 20(%rdi,%rcx,4)
	movl	24(%rsi,%rcx,4), %ebx
	movl	%ebx, 24(%rdi,%rcx,4)
	leaq	8(%rcx), %rbx
	movl	28(%rsi,%rcx,4), %eax
	movl	%eax, 28(%rdi,%rcx,4)
	addq	$16, %rcx
	cmpq	%r8, %rcx
	jbe	 .L2
.L1:
	cmpl	%edx, %ebx
	jge	 .L0
	movl	%ebx, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L3
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r11,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L4
	leaq	(%rdi,%r11,4), %rcx
	leaq	(%rsi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jb	 .L3
.L4:
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	movl	%r14d, %r10d
	andl	$3, %r10d
	cmpq	$24, %rcx
	jae	 .L5
	xorl	%ecx, %ecx
	jmp	 .L6
.L5:
	andq	$-4, %r14
	leaq	(%rdi,%rax,4), %rbx
	addq	$112, %rbx
	leaq	(%rsi,%rax,4), %rdx
	addq	$112, %rdx
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
.L7:
	movups	-112(%rdx,%rcx,4), %xmm0
	movups	-96(%rdx,%rcx,4), %xmm1
	movups	%xmm0, -112(%rbx,%rcx,4)
	movups	%xmm1, -96(%rbx,%rcx,4)
	movups	-80(%rdx,%rcx,4), %xmm0
	movups	-64(%rdx,%rcx,4), %xmm1
	movups	%xmm0, -80(%rbx,%rcx,4)
	movups	%xmm1, -64(%rbx,%rcx,4)
	movups	-48(%rdx,%rcx,4), %xmm0
	movups	-32(%rdx,%rcx,4), %xmm1
	movups	%xmm0, -48(%rbx,%rcx,4)
	movups	%xmm1, -32(%rbx,%rcx,4)
	movups	-16(%rdx,%rcx,4), %xmm0
	movups	(%rdx,%rcx,4), %xmm1
	movups	%xmm0, -16(%rbx,%rcx,4)
	movups	%xmm1, (%rbx,%rcx,4)
	addq	$32, %rcx
	addq	$-4, %r14
	jne	 .L7
.L6:
	testq	%r10, %r10
	je	 .L8
	addq	%rax, %rcx
	leaq	(%rdi,%rcx,4), %rdx
	addq	$16, %rdx
	leaq	(%rsi,%rcx,4), %rcx
	addq	$16, %rcx
	shlq	$5, %r10
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
.L9:
	movups	-16(%rcx,%rbx), %xmm0
	movups	(%rcx,%rbx), %xmm1
	movups	%xmm0, -16(%rdx,%rbx)
	movups	%xmm1, (%rdx,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r10
	jne	 .L9
.L8:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L3:
	movl	%r11d, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r11, %rcx
	andq	$3, %rdx
	je	 .L10
	nopw	(%rax,%rax)
.L11:
	movl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L11
.L10:
	cmpq	$3, %rcx
	jb	 .L0
nopw	%cs:(%rax,%rax)
.L12:
	movl	(%rsi,%rax,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ecx
	movl	%ecx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ecx
	movl	%ecx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ecx
	movl	%ecx, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r11
	jne	 .L12
.L0:
	popq	%rbx
	popq	%r14
	retq