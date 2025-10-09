matsub:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	testl	%ecx, %ecx
	jle	 .L0
	movl	%edx, %r8d
	movl	%ecx, %ebx
	cmpl	$8, %edx
	jae	 .L1
	shlq	$2, %r8
	movl	$24, %eax
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	addq	%r8, %rax
	addq	$-1, %rbx
	je	 .L0
.L2:
	movl	-24(%rsi,%rax), %ecx
	subl	-24(%rdi,%rax), %ecx
	movl	%ecx, -24(%rdi,%rax)
	cmpl	$1, %edx
	je	 .L3
	movl	-20(%rsi,%rax), %ecx
	subl	-20(%rdi,%rax), %ecx
	movl	%ecx, -20(%rdi,%rax)
	cmpl	$2, %edx
	je	 .L3
	movl	-16(%rsi,%rax), %ecx
	subl	-16(%rdi,%rax), %ecx
	movl	%ecx, -16(%rdi,%rax)
	cmpl	$3, %edx
	je	 .L3
	movl	-12(%rsi,%rax), %ecx
	subl	-12(%rdi,%rax), %ecx
	movl	%ecx, -12(%rdi,%rax)
	cmpl	$4, %edx
	je	 .L3
	movl	-8(%rsi,%rax), %ecx
	subl	-8(%rdi,%rax), %ecx
	movl	%ecx, -8(%rdi,%rax)
	cmpl	$5, %edx
	je	 .L3
	movl	-4(%rsi,%rax), %ecx
	subl	-4(%rdi,%rax), %ecx
	movl	%ecx, -4(%rdi,%rax)
	cmpl	$6, %edx
	je	 .L3
	movl	(%rsi,%rax), %ecx
	subl	(%rdi,%rax), %ecx
	movl	%ecx, (%rdi,%rax)
	jmp	 .L3
.L1:
	movq	%r8, %rax
	negq	%rax
	movq	%rax, -32(%rsp)
	leaq	(,%r8,4), %rax
	movq	%rax, -24(%rsp)
	leaq	48(%rdi), %r11
	leaq	48(%rsi), %r12
	leaq	-8(%r8), %rax
	movq	%rax, -40(%rsp)
	xorl	%eax, %eax
	movq	%rax, -48(%rsp)
	movq	%rdi, %r15
	movq	%rsi, %rbp
	xorl	%r13d, %r13d
	movq	%rdi, -96(%rsp)
	movq	%rbx, -56(%rsp)
	movq	%rsi, -72(%rsp)
	movl	%edx, -60(%rsp)
	jmp	 .L4
	nopl	(%rax)
.L6:
	addq	$1, %r13
	movq	-24(%rsp), %rax
	addq	%rax, %rbp
	addq	%rax, %r15
	movq	%rsi, %r11
	addq	%rax, %r11
	movq	-8(%rsp), %r12
	addq	%rax, %r12
	subq	%r8, -48(%rsp)
	cmpq	%rbx, %r13
	movq	-72(%rsp), %rsi
	je	 .L0
.L4:
	movq	%r13, %rax
	imulq	%r8, %rax
	movq	%rax, -16(%rsp)
	addq	%r8, %rax
	leaq	(%rdi,%rax,4), %rcx
	movq	%rcx, -88(%rsp)
	leaq	(%rsi,%rax,4), %rax
	movq	%rax, -80(%rsp)
	movq	%r12, -8(%rsp)
	movq	%r11, %rsi
	movq	%r8, %rax
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movq	%r9, %r14
	movl	(%rbp,%r9,4), %ecx
	subl	(%r15,%r9,4), %ecx
	movl	%ecx, (%r15,%r9,4)
	movl	4(%rbp,%r9,4), %ecx
	subl	4(%r15,%r9,4), %ecx
	movl	%ecx, 4(%r15,%r9,4)
	movl	8(%rbp,%r9,4), %ecx
	subl	8(%r15,%r9,4), %ecx
	movl	%ecx, 8(%r15,%r9,4)
	movl	12(%rbp,%r9,4), %ecx
	subl	12(%r15,%r9,4), %ecx
	movl	%ecx, 12(%r15,%r9,4)
	movl	16(%rbp,%r9,4), %ecx
	subl	16(%r15,%r9,4), %ecx
	movl	%ecx, 16(%r15,%r9,4)
	movl	20(%rbp,%r9,4), %ecx
	subl	20(%r15,%r9,4), %ecx
	movl	%ecx, 20(%r15,%r9,4)
	movl	24(%rbp,%r9,4), %ecx
	subl	24(%r15,%r9,4), %ecx
	movl	%ecx, 24(%r15,%r9,4)
	movl	28(%rbp,%r9,4), %ecx
	subl	28(%r15,%r9,4), %ecx
	addq	$8, %r9
	addq	$-32, %r10
	addq	$-8, %rax
	movl	%ecx, 28(%r15,%r14,4)
	addq	$32, %r11
	addq	$32, %r12
	leaq	16(%r14), %rcx
	cmpq	%r8, %rcx
	jbe	 .L5
	cmpl	%edx, %r9d
	jge	 .L6
	movq	%r8, %rcx
	subq	%r9, %rcx
	cmpq	$8, %rcx
	jb	 .L7
	movq	%r15, %rbx
	subq	%r10, %rbx
	cmpq	-80(%rsp), %rbx
	jae	 .L8
	movq	%rcx, %rdi
	movq	%rbp, %rcx
	subq	%r10, %rcx
	cmpq	-88(%rsp), %rcx
	movq	%rdi, %rcx
	jae	 .L8
	movq	-96(%rsp), %rdi
	movq	-56(%rsp), %rbx
	jmp	 .L7
.L8:
	movq	-72(%rsp), %rbx
	movq	%rcx, -80(%rsp)
	andq	$-8, %rcx
	movq	%rcx, -88(%rsp)
	addq	$-8, %rcx
	movq	%rcx, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	testq	%rcx, %rcx
	je	 .L9
	movq	-40(%rsp), %r10
	subq	%r14, %r10
	andq	$-8, %r10
	addq	$-8, %r10
	shrq	$3, %r10
	addq	$1, %r10
	andq	$-2, %r10
	xorl	%edi, %edi
	nopl	(%rax,%rax)
.L10:
	movdqu	-48(%r12,%rdi,4), %xmm0
	movdqu	-32(%r12,%rdi,4), %xmm1
	movdqu	-48(%r11,%rdi,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	-32(%r11,%rdi,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	-16(%r11,%rdi,4), %xmm2
	movdqu	(%r11,%rdi,4), %xmm3
	movdqu	%xmm0, -48(%r11,%rdi,4)
	movdqu	%xmm1, -32(%r11,%rdi,4)
	movdqu	-16(%r12,%rdi,4), %xmm0
	psubd	%xmm2, %xmm0
	movdqu	(%r12,%rdi,4), %xmm1
	psubd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%r11,%rdi,4)
	movdqu	%xmm1, (%r11,%rdi,4)
	addq	$16, %rdi
	addq	$-2, %r10
	jne	 .L10
	testb	$1, %dl
	je	 .L11
.L14:
	subq	-48(%rsp), %rdi
	addq	%r9, %rdi
	movdqu	(%rbx,%rdi,4), %xmm0
	movdqu	16(%rbx,%rdi,4), %xmm1
	movq	-96(%rsp), %rcx
	movdqu	(%rcx,%rdi,4), %xmm2
	psubd	%xmm2, %xmm0
	movdqu	16(%rcx,%rdi,4), %xmm2
	psubd	%xmm2, %xmm1
	movdqu	%xmm0, (%rcx,%rdi,4)
	movdqu	%xmm1, 16(%rcx,%rdi,4)
.L11:
	movq	-88(%rsp), %rcx
	cmpq	%rcx, -80(%rsp)
	movl	-60(%rsp), %edx
	movq	-96(%rsp), %rdi
	movq	-56(%rsp), %rbx
	je	 .L6
	andq	$-8, %rax
	addq	%rax, %r9
	nopl	(%rax,%rax)
.L7:
	movl	%r8d, %ecx
	subl	%r9d, %ecx
	movq	%r9, %rax
	testb	$1, %cl
	je	 .L12
	movq	-16(%rsp), %rcx
	addq	%r9, %rcx
	movq	-72(%rsp), %rax
	movl	(%rax,%rcx,4), %eax
	subl	(%rdi,%rcx,4), %eax
	movl	%eax, (%rdi,%rcx,4)
	leaq	1(%r9), %rax
.L12:
	notq	%r9
	cmpq	-32(%rsp), %r9
	je	 .L6
nopw	%cs:(%rax,%rax)
.L13:
	movl	(%rbp,%rax,4), %ecx
	subl	(%r15,%rax,4), %ecx
	movl	%ecx, (%r15,%rax,4)
	movl	4(%rbp,%rax,4), %ecx
	subl	4(%r15,%rax,4), %ecx
	movl	%ecx, 4(%r15,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %r8
	jne	 .L13
	jmp	 .L6
.L9:
	xorl	%edi, %edi
	testb	$1, %dl
	jne	 .L14
	jmp	 .L11
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq