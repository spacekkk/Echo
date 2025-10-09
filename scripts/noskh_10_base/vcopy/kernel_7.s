vcopy:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %ecx
	leaq	(%rsi,%rcx,4), %rbx
	cmpq	%rdi, %rbx
	jbe	 .L2
	leaq	(%rdi,%rcx,4), %rcx
	cmpq	%rsi, %rcx
	ja	 .L1
.L2:
	movl	%edx, %ecx
	andl	$-8, %ecx
	je	 .L1
	movl	%ecx, %ecx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L3:
	movl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	movl	4(%rsi,%rax,4), %ebx
	movl	%ebx, 4(%rdi,%rax,4)
	movl	8(%rsi,%rax,4), %ebx
	movl	%ebx, 8(%rdi,%rax,4)
	movl	12(%rsi,%rax,4), %ebx
	movl	%ebx, 12(%rdi,%rax,4)
	movl	16(%rsi,%rax,4), %ebx
	movl	%ebx, 16(%rdi,%rax,4)
	movl	20(%rsi,%rax,4), %ebx
	movl	%ebx, 20(%rdi,%rax,4)
	movl	24(%rsi,%rax,4), %ebx
	movl	%ebx, 24(%rdi,%rax,4)
	movl	28(%rsi,%rax,4), %ebx
	movl	%ebx, 28(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%rcx, %rax
	jb	 .L3
.L1:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L4
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r11,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L5
	leaq	(%rdi,%r11,4), %rcx
	leaq	(%rsi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jb	 .L4
.L5:
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r14
	shrq	$3, %r14
	addq	$1, %r14
	movl	%r14d, %r10d
	andl	$3, %r10d
	cmpq	$24, %rcx
	jae	 .L6
	xorl	%ecx, %ecx
	jmp	 .L7
.L6:
	andq	$-4, %r14
	leaq	(%rdi,%rax,4), %rbx
	addq	$112, %rbx
	leaq	(%rsi,%rax,4), %rdx
	addq	$112, %rdx
	xorl	%ecx, %ecx
	nop
.L8:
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
	jne	 .L8
.L7:
	testq	%r10, %r10
	je	 .L9
	addq	%rax, %rcx
	leaq	(%rdi,%rcx,4), %rdx
	addq	$16, %rdx
	leaq	(%rsi,%rcx,4), %rcx
	addq	$16, %rcx
	shlq	$5, %r10
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
.L10:
	movups	-16(%rcx,%rbx), %xmm0
	movups	(%rcx,%rbx), %xmm1
	movups	%xmm0, -16(%rdx,%rbx)
	movups	%xmm1, (%rdx,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r10
	jne	 .L10
.L9:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L4:
	movl	%r11d, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r11, %rcx
	andq	$3, %rdx
	je	 .L11
	nopw	(%rax,%rax)
.L12:
	movl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L12
.L11:
	cmpq	$3, %rcx
	jb	 .L0
nopw	%cs:(%rax,%rax)
.L13:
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
	jne	 .L13
.L0:
	popq	%rbx
	popq	%r14
	retq