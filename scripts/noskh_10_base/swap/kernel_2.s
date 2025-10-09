swap:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %ecx
	leaq	(%rdi,%rcx,4), %rbx
	cmpq	%rsi, %rbx
	jle	 .L2
	leaq	(%rsi,%rcx,4), %rcx
	cmpq	%rdi, %rcx
	jg	 .L1
.L2:
	leal	-8(%rdx), %r10d
	movl	%r10d, %eax
	andl	$-8, %eax
	leaq	(%rsi,%rax), %rcx
	addq	$16, %rcx
	cmpq	%rdi, %rcx
	jbe	 .L3
	addq	%rdi, %rax
	addq	$16, %rax
	cmpq	%rsi, %rax
	jbe	 .L3
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movq	(%rdi,%rax), %rcx
	movq	(%rsi,%rax), %rbx
	movq	%rbx, (%rdi,%rax)
	movq	%rcx, (%rsi,%rax)
	movq	8(%rdi,%rax), %rcx
	movq	8(%rsi,%rax), %rbx
	movq	%rbx, 8(%rdi,%rax)
	movq	%rcx, 8(%rsi,%rax)
	addq	$8, %rax
	cmpq	%r10, %rax
	jbe	 .L4
	jmp	 .L1
.L3:
	movq	(%rdi), %r9
	movq	(%rsi), %r11
	movq	%r10, %r8
	shrq	$3, %r8
	addq	$1, %r8
	cmpl	$8, %r10d
	jae	 .L5
	xorl	%eax, %eax
	jmp	 .L6
.L5:
	movl	%r8d, %r10d
	andl	$-2, %r10d
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L7:
	movq	%r11, (%rdi,%rax)
	movq	%r9, (%rsi,%rax)
	movq	8(%rdi,%rax), %rbx
	movq	8(%rsi,%rax), %rcx
	movq	%rcx, 8(%rdi,%rax)
	movq	%rbx, 8(%rsi,%rax)
	movq	%rbx, 8(%rdi,%rax)
	movq	%rcx, 8(%rsi,%rax)
	movq	16(%rdi,%rax), %r11
	movq	16(%rsi,%rax), %r9
	movq	%r9, 16(%rdi,%rax)
	movq	%r11, 16(%rsi,%rax)
	addq	$16, %rax
	addq	$-2, %r10
	jne	 .L7
.L6:
	testb	$1, %r8b
	je	 .L1
	movq	%r11, (%rdi,%rax)
	movq	%r9, (%rsi,%rax)
	movq	8(%rdi,%rax), %rcx
	movq	8(%rsi,%rax), %rbx
	movq	%rbx, 8(%rdi,%rax)
	movq	%rcx, 8(%rsi,%rax)
	addq	$8, %rax
.L1:
	cmpl	%edx, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%edx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L8
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r11,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L9
	leaq	(%rdi,%r11,4), %rcx
	leaq	(%rsi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jb	 .L8
.L9:
	movq	%r9, %r8
	andq	$-8, %r8
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L10
	movq	%r10, %r14
	andq	$-2, %r14
	leaq	(%rsi,%rax,4), %rbx
	addq	$48, %rbx
	leaq	(%rdi,%rax,4), %rcx
	addq	$48, %rcx
	xorl	%edx, %edx
	nopl	(%rax)
.L11:
	movups	-48(%rcx,%rdx,4), %xmm0
	movups	-32(%rcx,%rdx,4), %xmm1
	movups	-48(%rbx,%rdx,4), %xmm2
	movups	-32(%rbx,%rdx,4), %xmm3
	movups	%xmm2, -48(%rcx,%rdx,4)
	movups	%xmm3, -32(%rcx,%rdx,4)
	movups	%xmm0, -48(%rbx,%rdx,4)
	movups	%xmm1, -32(%rbx,%rdx,4)
	movups	-16(%rcx,%rdx,4), %xmm0
	movups	(%rcx,%rdx,4), %xmm1
	movups	-16(%rbx,%rdx,4), %xmm2
	movups	(%rbx,%rdx,4), %xmm3
	movups	%xmm2, -16(%rcx,%rdx,4)
	movups	%xmm3, (%rcx,%rdx,4)
	movups	%xmm0, -16(%rbx,%rdx,4)
	movups	%xmm1, (%rbx,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %r14
	jne	 .L11
	testb	$1, %r10b
	je	 .L12
.L15:
	addq	%rax, %rdx
	movups	(%rdi,%rdx,4), %xmm0
	movups	16(%rdi,%rdx,4), %xmm1
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
	movups	%xmm0, (%rsi,%rdx,4)
	movups	%xmm1, 16(%rsi,%rdx,4)
.L12:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L8:
	movl	%r11d, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	testb	$1, %dl
	je	 .L13
	movl	(%rdi,%rax,4), %edx
	movl	(%rsi,%rax,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
	movl	%edx, (%rsi,%rax,4)
	addq	$1, %rax
.L13:
	addq	%r11, %rcx
	je	 .L0
.L14:
	movl	(%rdi,%rax,4), %ecx
	movl	(%rsi,%rax,4), %edx
	movl	%edx, (%rdi,%rax,4)
	movl	%ecx, (%rsi,%rax,4)
	movl	4(%rdi,%rax,4), %ecx
	movl	4(%rsi,%rax,4), %edx
	movl	%edx, 4(%rdi,%rax,4)
	movl	%ecx, 4(%rsi,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %r11
	jne	 .L14
.L0:
	popq	%rbx
	popq	%r14
	retq
.L10:
	xorl	%edx, %edx
	testb	$1, %r10b
	jne	 .L15
	jmp	 .L12