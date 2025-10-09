matsub:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movl	%ecx, -92(%rsp)
	testl	%edx, %edx
	jle	 .L0
	cmpl	$0, -92(%rsp)
	jle	 .L0
	movl	-92(%rsp), %ecx
	movl	%ecx, %eax
	andl	$-8, %eax
	movq	%rsi, -88(%rsp)
	movq	%rdi, -80(%rsp)
	je	 .L1
	movl	%eax, %eax
	movl	%ecx, %r10d
	movl	%edx, %r15d
	movq	%r10, %rcx
	negq	%rcx
	movq	%rcx, -8(%rsp)
	leaq	(,%r10,4), %rcx
	movq	%rcx, -56(%rsp)
	leaq	48(%rdi), %r12
	leaq	48(%rsi), %r11
	leaq	-8(%r10), %rdx
	movq	%rdx, -24(%rsp)
	xorl	%edx, %edx
	movq	%rdx, -72(%rsp)
	movq	%rsi, %rdx
	movq	%rdi, %r14
	xorl	%ecx, %ecx
	movq	%r15, -32(%rsp)
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	addq	$1, %rcx
	movq	-56(%rsp), %rsi
	addq	%rsi, %r14
	addq	%rsi, %rdx
	movq	-40(%rsp), %r12
	addq	%rsi, %r12
	addq	%rsi, %r11
	subq	%r10, -72(%rsp)
	cmpq	%r15, %rcx
	movq	-88(%rsp), %rsi
	movq	-80(%rsp), %rdi
	je	 .L0
.L2:
	movq	%rcx, %rbp
	imulq	%r10, %rbp
	movq	%rbp, -48(%rsp)
	leaq	(%r10,%rbp), %rbx
	leaq	(%rdi,%rbx,4), %rbp
	leaq	(%rsi,%rbx,4), %rbx
	movq	%r11, %r13
	movq	%r12, -40(%rsp)
	movq	%r10, %r8
	xorl	%esi, %esi
	xorl	%edi, %edi
	nopl	(%rax)
.L3:
	movq	%rdi, %r9
	movl	(%rdx,%rdi,4), %edi
	subl	%edi, (%r14,%r9,4)
	movl	4(%rdx,%r9,4), %edi
	subl	%edi, 4(%r14,%r9,4)
	movl	8(%rdx,%r9,4), %edi
	subl	%edi, 8(%r14,%r9,4)
	movl	12(%rdx,%r9,4), %edi
	subl	%edi, 12(%r14,%r9,4)
	movl	16(%rdx,%r9,4), %edi
	subl	%edi, 16(%r14,%r9,4)
	movl	20(%rdx,%r9,4), %edi
	subl	%edi, 20(%r14,%r9,4)
	movl	24(%rdx,%r9,4), %edi
	subl	%edi, 24(%r14,%r9,4)
	movl	28(%rdx,%r9,4), %edi
	subl	%edi, 28(%r14,%r9,4)
	leaq	8(%r9), %rdi
	addq	$-32, %rsi
	addq	$-8, %r8
	addq	$32, %r12
	addq	$32, %r13
	cmpq	%rax, %rdi
	jb	 .L3
	cmpl	-92(%rsp), %edi
	jge	 .L4
	movq	%rbp, -64(%rsp)
	movq	%r10, %rbp
	subq	%rdi, %rbp
	cmpq	$8, %rbp
	jb	 .L5
	movq	%rbx, %r15
	movq	%r14, %rbx
	subq	%rsi, %rbx
	cmpq	%r15, %rbx
	jae	 .L6
	movq	%rdx, %rbx
	subq	%rsi, %rbx
	cmpq	-64(%rsp), %rbx
	jb	 .L5
.L6:
	movq	%rbp, %rsi
	andq	$-8, %rsi
	movq	%rsi, -16(%rsp)
	addq	$-8, %rsi
	movq	%rsi, %rbx
	shrq	$3, %rbx
	addq	$1, %rbx
	movq	%rbx, -64(%rsp)
	testq	%rsi, %rsi
	je	 .L7
	movq	-24(%rsp), %r15
	subq	%r9, %r15
	andq	$-8, %r15
	addq	$-8, %r15
	shrq	$3, %r15
	addq	$1, %r15
	andq	$-2, %r15
	xorl	%esi, %esi
	nop
.L8:
	movdqu	-48(%r13,%rsi,4), %xmm0
	movdqu	-32(%r13,%rsi,4), %xmm1
	movdqu	-48(%r12,%rsi,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%r12,%rsi,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%r12,%rsi,4), %xmm1
	movdqu	(%r12,%rsi,4), %xmm3
	movdqu	%xmm2, -48(%r12,%rsi,4)
	movdqu	%xmm0, -32(%r12,%rsi,4)
	movdqu	-16(%r13,%rsi,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%r13,%rsi,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%r12,%rsi,4)
	movdqu	%xmm3, (%r12,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %r15
	jne	 .L8
	testb	$1, -64(%rsp)
	je	 .L9
.L12:
	subq	-72(%rsp), %rsi
	addq	%rdi, %rsi
	movq	-88(%rsp), %rbx
	movdqu	(%rbx,%rsi,4), %xmm0
	movdqu	16(%rbx,%rsi,4), %xmm1
	movq	-80(%rsp), %rbx
	movdqu	(%rbx,%rsi,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rbx,%rsi,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rbx,%rsi,4)
	movdqu	%xmm0, 16(%rbx,%rsi,4)
.L9:
	cmpq	-16(%rsp), %rbp
	movq	-32(%rsp), %r15
	je	 .L4
	andq	$-8, %r8
	addq	%r8, %rdi
nopw	%cs:(%rax,%rax)
	nop
.L5:
	movq	-88(%rsp), %r8
	movl	%r10d, %ebx
	subl	%edi, %ebx
	movq	%rdi, %rsi
	testb	$1, %bl
	je	 .L10
	movq	-48(%rsp), %rbp
	addq	%rdi, %rbp
	movl	(%r8,%rbp,4), %esi
	movq	-80(%rsp), %rbx
	subl	%esi, (%rbx,%rbp,4)
	leaq	1(%rdi), %rsi
.L10:
	notq	%rdi
	cmpq	-8(%rsp), %rdi
	movq	-32(%rsp), %r15
	je	 .L4
	nopl	(%rax)
.L11:
	movl	(%rdx,%rsi,4), %edi
	subl	%edi, (%r14,%rsi,4)
	movl	4(%rdx,%rsi,4), %edi
	subl	%edi, 4(%r14,%rsi,4)
	addq	$2, %rsi
	cmpq	%rsi, %r10
	jne	 .L11
	jmp	 .L4
.L7:
	xorl	%esi, %esi
	testb	$1, -64(%rsp)
	jne	 .L12
	jmp	 .L9
.L1:
	movl	%ecx, %r13d
	movl	%edx, %r14d
	movl	%r13d, %eax
	andl	$-8, %eax
	movq	%rax, -40(%rsp)
	addq	$-8, %rax
	movq	%rax, -48(%rsp)
	movq	%rax, %rcx
	shrq	$3, %rcx
	addq	$1, %rcx
	movq	%rcx, %rax
	movq	%rcx, -72(%rsp)
	andq	$-2, %rcx
	movq	%rcx, -56(%rsp)
	movq	%r13, %r15
	negq	%r15
	leaq	48(%rdi), %rbp
	leaq	(,%r13,4), %r12
	leaq	48(%rsi), %r11
	leaq	4(%rsi), %rdx
	leaq	4(%rdi), %rax
	xorl	%r10d, %r10d
	jmp	 .L13
	nopl	(%rax)
.L17:
	addq	$1, %r10
	addq	%r12, %rbp
	addq	%r12, %r11
	addq	%r12, %rdx
	addq	%r12, %rax
	cmpq	%r14, %r10
	je	 .L0
.L13:
	movq	%r10, %r9
	imulq	%r13, %r9
	cmpl	$8, -92(%rsp)
	jb	 .L14
	leaq	(%r9,%r13), %rcx
	leaq	(%rsi,%rcx,4), %rdi
	movq	-80(%rsp), %rsi
	leaq	(%rsi,%r9,4), %r8
	cmpq	%rdi, %r8
	movq	-80(%rsp), %rdi
	movq	-88(%rsp), %rsi
	jae	 .L15
	leaq	(%rsi,%r9,4), %rbx
	leaq	(%rdi,%rcx,4), %rcx
	cmpq	%rcx, %rbx
	jae	 .L15
.L14:
	xorl	%ecx, %ecx
.L22:
	movq	%rcx, %rbx
	testb	$1, %r13b
	je	 .L16
	addq	%rcx, %r9
	movl	(%rsi,%r9,4), %ebx
	subl	%ebx, (%rdi,%r9,4)
	movq	%rcx, %rbx
	orq	$1, %rbx
.L16:
	notq	%rcx
	cmpq	%r15, %rcx
	je	 .L17
	nopl	(%rax)
.L18:
	movl	-4(%rdx,%rbx,4), %ecx
	subl	%ecx, -4(%rax,%rbx,4)
	movl	(%rdx,%rbx,4), %ecx
	subl	%ecx, (%rax,%rbx,4)
	addq	$2, %rbx
	cmpq	%rbx, %r13
	jne	 .L18
	jmp	 .L17
	nopl	(%rax)
.L15:
	cmpq	$0, -48(%rsp)
	je	 .L19
	movq	-56(%rsp), %rbx
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L20:
	movdqu	-48(%r11,%rcx,4), %xmm0
	movdqu	-32(%r11,%rcx,4), %xmm1
	movdqu	-48(%rbp,%rcx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	-32(%rbp,%rcx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	-16(%rbp,%rcx,4), %xmm1
	movdqu	(%rbp,%rcx,4), %xmm3
	movdqu	%xmm2, -48(%rbp,%rcx,4)
	movdqu	%xmm0, -32(%rbp,%rcx,4)
	movdqu	-16(%r11,%rcx,4), %xmm0
	psubd	%xmm0, %xmm1
	movdqu	(%r11,%rcx,4), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	%xmm1, -16(%rbp,%rcx,4)
	movdqu	%xmm3, (%rbp,%rcx,4)
	addq	$16, %rcx
	addq	$-2, %rbx
	jne	 .L20
	testb	$1, -72(%rsp)
	je	 .L21
.L23:
	addq	%r9, %rcx
	movdqu	(%rsi,%rcx,4), %xmm0
	movdqu	16(%rsi,%rcx,4), %xmm1
	movdqu	(%rdi,%rcx,4), %xmm2
	psubd	%xmm0, %xmm2
	movdqu	16(%rdi,%rcx,4), %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
.L21:
	movq	-40(%rsp), %rbx
	movq	%rbx, %rcx
	cmpq	%r13, %rbx
	je	 .L17
	jmp	 .L22
.L19:
	xorl	%ecx, %ecx
	testb	$1, -72(%rsp)
	jne	 .L23
	jmp	 .L21
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq