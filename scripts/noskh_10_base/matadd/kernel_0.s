matadd:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdx, -104(%rsp)
	movq	%rsi, -120(%rsp)
	movq	%rdi, -112(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r8d, %r8d
	jle	 .L0
	movl	%ecx, %ebp
	leal	-1(%r8), %ecx
	movl	%r8d, %eax
	andl	$-2, %eax
	je	 .L1
	movl	%eax, %eax
	movl	%r8d, %edx
	testb	$1, %r8b
	movq	%rdx, -72(%rsp)
	jne	 .L2
	movl	%ebp, %ebx
	leaq	-1(%rax), %rdi
	movq	%rdi, %rcx
	shrq	%rcx
	leaq	1(%rcx), %rsi
	addq	$-1, %rcx
	movq	%rcx, -88(%rsp)
	movq	%rcx, %rbp
	shrq	%rbp
	addq	$1, %rbp
	movq	%rsi, -32(%rsp)
	andq	$-2, %rsi
	movq	%rsi, -48(%rsp)
	leaq	(%rsi,%rsi), %rcx
	movq	%rcx, -56(%rsp)
	movq	%rbp, %rcx
	movq	%rbp, -40(%rsp)
	andq	$-2, %rbp
	movq	%rbp, -64(%rsp)
	movq	-104(%rsp), %rcx
	leaq	16(%rcx), %rbp
	leaq	(,%rdx,4), %rsi
	movq	%rsi, -16(%rsp)
	movq	-120(%rsp), %r9
	leaq	16(%r9), %r15
	movq	-112(%rsp), %r11
	leaq	16(%r11), %rsi
	leaq	4(%rcx), %r14
	xorl	%r10d, %r10d
	movq	%rdx, %r8
	movq	%rbx, -80(%rsp)
	movq	%rdi, -96(%rsp)
	jmp	 .L3
	nopl	(%rax)
.L6:
	addq	$1, %r10
	movq	-16(%rsp), %rcx
	addq	%rcx, %rbp
	addq	%rcx, %r15
	addq	%rcx, %rsi
	addq	%rcx, %r9
	addq	%rcx, %r14
	addq	%rcx, %r11
	cmpq	%rbx, %r10
	je	 .L0
.L3:
	cmpq	$1, %rdi
	jne	 .L4
	xorl	%ecx, %ecx
	nopl	(%rax)
.L5:
	movl	(%r9,%rcx,4), %edx
	addl	(%r11,%rcx,4), %edx
	movl	%edx, -4(%r14,%rcx,4)
	movl	4(%r9,%rcx,4), %edx
	addl	4(%r11,%rcx,4), %edx
	movl	%edx, (%r14,%rcx,4)
	addq	$2, %rcx
	cmpq	%rax, %rcx
	jb	 .L5
	jmp	 .L6
nopw	%cs:(%rax,%rax)
.L4:
	movq	%r10, %r12
	imulq	%r8, %r12
	leaq	(%r12,%rax), %rcx
	movq	-104(%rsp), %rdi
	leaq	(%rdi,%r12,4), %rbx
	leaq	(%rdi,%rcx,4), %rdi
	movq	-120(%rsp), %rdx
	leaq	(%rdx,%rcx,4), %r13
	leaq	(%rdx,%r12,4), %rdx
	movq	%rdx, -24(%rsp)
	movq	-112(%rsp), %rdx
	leaq	(%rdx,%rcx,4), %rcx
	leaq	(%rdx,%r12,4), %r8
	cmpq	%rcx, %rbx
	setb	%cl
	cmpq	%rdi, %r8
	setb	%r8b
	cmpq	%r13, %rbx
	setb	%bl
	cmpq	%rdi, -24(%rsp)
	setb	%r13b
	testb	%r8b, %cl
	jne	 .L7
	movl	$0, %ecx
	andb	%r13b, %bl
	movq	-72(%rsp), %r8
	movq	-80(%rsp), %rbx
	movq	-96(%rsp), %rdi
	jne	 .L5
	cmpq	$2, -88(%rsp)
	jae	 .L8
	xorl	%r13d, %r13d
	jmp	 .L9
.L7:
	xorl	%ecx, %ecx
	movq	-72(%rsp), %r8
	movq	-80(%rsp), %rbx
	movq	-96(%rsp), %rdi
	jmp	 .L5
.L8:
	movq	-64(%rsp), %rcx
	xorl	%r13d, %r13d
.L10:
	movdqu	-16(%rsi,%r13,8), %xmm0
	movdqu	-16(%r15,%r13,8), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, -16(%rbp,%r13,8)
	movdqu	(%rsi,%r13,8), %xmm0
	movdqu	(%r15,%r13,8), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rbp,%r13,8)
	addq	$4, %r13
	addq	$-2, %rcx
	jne	 .L10
.L9:
	testb	$1, -40(%rsp)
	je	 .L11
	leaq	(%r12,%r13,2), %rcx
	movq	-112(%rsp), %rdx
	movdqu	(%rdx,%rcx,4), %xmm0
	movq	-120(%rsp), %rdx
	movdqu	(%rdx,%rcx,4), %xmm1
	paddd	%xmm0, %xmm1
	movq	-104(%rsp), %rdx
	movdqu	%xmm1, (%rdx,%rcx,4)
.L11:
	movq	-56(%rsp), %rcx
	movq	-48(%rsp), %rdx
	cmpq	%rdx, -32(%rsp)
	jne	 .L5
	jmp	 .L6
.L1:
	testb	$1, %r8b
	je	 .L0
	movl	%r8d, %r8d
	movl	%ecx, %r10d
	movl	%ebp, %r9d
	cmpl	$1, %ebp
	jne	 .L12
	xorl	%edi, %edi
	jmp	 .L13
.L2:
	movl	%ecx, %r10d
	movl	%ebp, %r11d
	leaq	-1(%rax), %rcx
	movq	%rcx, -16(%rsp)
	shrq	%rcx
	leaq	1(%rcx), %rsi
	addq	$-1, %rcx
	movq	%rcx, -32(%rsp)
	movq	%rcx, %rdi
	shrq	%rdi
	addq	$1, %rdi
	movq	%rsi, -40(%rsp)
	andq	$-2, %rsi
	movq	%rsi, -56(%rsp)
	leaq	(%rsi,%rsi), %rcx
	movq	%rcx, -64(%rsp)
	movq	%rdi, %rcx
	movq	%rdi, -48(%rsp)
	andq	$-2, %rdi
	movq	%rdi, -8(%rsp)
	movq	-104(%rsp), %rcx
	leaq	16(%rcx), %rbp
	leaq	(,%rdx,4), %r13
	movq	-120(%rsp), %rsi
	leaq	16(%rsi), %r12
	movq	-112(%rsp), %rdi
	leaq	16(%rdi), %r14
	leaq	4(%rcx), %r15
	xorl	%r9d, %r9d
	movq	%rdx, %r8
	movq	%r10, -96(%rsp)
	movq	%r11, -88(%rsp)
	jmp	 .L14
	nop
.L17:
	addq	%r10, %rbx
	movq	-120(%rsp), %rcx
	movl	(%rcx,%rbx,4), %ecx
	movq	-112(%rsp), %rdx
	addl	(%rdx,%rbx,4), %ecx
	movq	-104(%rsp), %rdx
	movl	%ecx, (%rdx,%rbx,4)
	addq	$1, %r9
	addq	%r13, %rbp
	addq	%r13, %r12
	addq	%r13, %r14
	addq	%r13, %rsi
	addq	%r13, %r15
	addq	%r13, %rdi
	cmpq	%r11, %r9
	je	 .L0
.L14:
	movq	%r9, %rbx
	imulq	%r8, %rbx
	cmpq	$1, -16(%rsp)
	jne	 .L15
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L16:
	movl	(%rsi,%rcx,4), %edx
	addl	(%rdi,%rcx,4), %edx
	movl	%edx, -4(%r15,%rcx,4)
	movl	4(%rsi,%rcx,4), %edx
	addl	4(%rdi,%rcx,4), %edx
	movl	%edx, (%r15,%rcx,4)
	addq	$2, %rcx
	cmpq	%rax, %rcx
	jb	 .L16
	jmp	 .L17
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L15:
	leaq	(%rbx,%rax), %rcx
	movq	-104(%rsp), %r8
	leaq	(%r8,%rbx,4), %r11
	leaq	(%r8,%rcx,4), %r8
	movq	-120(%rsp), %r10
	leaq	(%r10,%rcx,4), %rdx
	movq	%rdx, -80(%rsp)
	leaq	(%r10,%rbx,4), %rdx
	movq	%rdx, -24(%rsp)
	movq	-112(%rsp), %r10
	leaq	(%r10,%rcx,4), %rcx
	leaq	(%r10,%rbx,4), %r10
	cmpq	%rcx, %r11
	setb	%cl
	cmpq	%r8, %r10
	setb	%r10b
	cmpq	-80(%rsp), %r11
	setb	%dl
	cmpq	%r8, -24(%rsp)
	setb	%r8b
	testb	%r10b, %cl
	jne	 .L18
	movl	$0, %ecx
	andb	%r8b, %dl
	movq	-72(%rsp), %r8
	movq	-96(%rsp), %r10
	movq	-88(%rsp), %r11
	jne	 .L16
	cmpq	$2, -32(%rsp)
	jae	 .L19
	xorl	%ecx, %ecx
	jmp	 .L20
.L18:
	xorl	%ecx, %ecx
	movq	-72(%rsp), %r8
	movq	-96(%rsp), %r10
	movq	-88(%rsp), %r11
	jmp	 .L16
.L19:
	movq	-8(%rsp), %rdx
	xorl	%ecx, %ecx
	nop
.L21:
	movdqu	-16(%r14,%rcx,8), %xmm0
	movdqu	-16(%r12,%rcx,8), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, -16(%rbp,%rcx,8)
	movdqu	(%r14,%rcx,8), %xmm0
	movdqu	(%r12,%rcx,8), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rbp,%rcx,8)
	addq	$4, %rcx
	addq	$-2, %rdx
	jne	 .L21
.L20:
	testb	$1, -48(%rsp)
	je	 .L22
	leaq	(%rbx,%rcx,2), %rcx
	movq	-112(%rsp), %rdx
	movdqu	(%rdx,%rcx,4), %xmm0
	movq	-120(%rsp), %rdx
	movdqu	(%rdx,%rcx,4), %xmm1
	paddd	%xmm0, %xmm1
	movq	-104(%rsp), %rdx
	movdqu	%xmm1, (%rdx,%rcx,4)
.L22:
	movq	-64(%rsp), %rcx
	movq	-56(%rsp), %rdx
	cmpq	%rdx, -40(%rsp)
	jne	 .L16
	jmp	 .L17
.L12:
	movl	%r9d, %r14d
	andl	$-2, %r14d
	leaq	(%r8,%r10), %rcx
	movq	-104(%rsp), %rax
	leaq	(%rax,%rcx,4), %r11
	leaq	(,%r8,8), %r15
	movq	-120(%rsp), %rsi
	leaq	(%rsi,%rcx,4), %r12
	movq	-112(%rsp), %rdx
	leaq	(%rdx,%rcx,4), %rbx
	leaq	(%rdx,%r10,4), %rdx
	leaq	(%rsi,%r10,4), %rbp
	leaq	(%rax,%r10,4), %rsi
	xorl	%ecx, %ecx
	xorl	%edi, %edi
	nopl	(%rax)
.L23:
	movl	(%rbp,%rcx), %eax
	addl	(%rdx,%rcx), %eax
	movl	%eax, (%rsi,%rcx)
	movl	(%r12,%rcx), %eax
	addl	(%rbx,%rcx), %eax
	movl	%eax, (%r11,%rcx)
	addq	$2, %rdi
	addq	%r15, %rcx
	cmpq	%rdi, %r14
	jne	 .L23
.L13:
	testb	$1, %r9b
	je	 .L0
	imulq	%r8, %rdi
	addq	%r10, %rdi
	movq	-120(%rsp), %rax
	movl	(%rax,%rdi,4), %eax
	movq	-112(%rsp), %rcx
	addl	(%rcx,%rdi,4), %eax
	movq	-104(%rsp), %rcx
	movl	%eax, (%rcx,%rdi,4)
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq