matadd:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, -112(%rsp)
	movq	%rdi, -120(%rsp)
	testl	%edx, %edx
	jle	 .L0
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jae	 .L1
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L1:
	movl	%ecx, %r10d
	andl	$-8, %r10d
	movl	%ecx, %eax
	shrl	$3, %eax
	movl	%eax, -100(%rsp)
	andl	$-2, %eax
	movl	%eax, -104(%rsp)
	testl	%r10d, %r10d
	je	 .L2
	movl	%r10d, %eax
	movl	%ecx, %r11d
	movl	%edx, %edx
	movq	%rdx, -24(%rsp)
	movq	%r11, %rdx
	subq	%rax, %rdx
	leaq	-8(%rdx), %rsi
	movq	%rsi, -56(%rsp)
	shrq	$3, %rsi
	addq	$1, %rsi
	movq	%rdx, -88(%rsp)
	andq	$-8, %rdx
	movq	%rdx, -72(%rsp)
	addq	%rax, %rdx
	movq	%rdx, -80(%rsp)
	movq	%rsi, %rdx
	movq	%rsi, -64(%rsp)
	andq	$-2, %rsi
	movq	%rsi, -8(%rsp)
	movq	%r11, %rdx
	negq	%rdx
	movq	%rdx, -48(%rsp)
	movq	-112(%rsp), %rdx
	leaq	28(%rdx), %rbp
	leaq	(,%r11,4), %rsi
	movq	%rsi, -32(%rsp)
	movq	-120(%rsp), %rsi
	leaq	28(%rsi), %r15
	leaq	48(%rsi,%rax,4), %r12
	leaq	(%rdx,%rax,4), %r13
	addq	$48, %r13
	addq	$4, %rdx
	leaq	4(%rsi), %r14
	xorl	%edi, %edi
	jmp	 .L3
	nopw	(%rax,%rax)
.L5:
	movq	-16(%rsp), %rdi
	addq	$1, %rdi
	movq	-32(%rsp), %rsi
	addq	%rsi, %rbp
	addq	%rsi, %r15
	addq	%rsi, %r12
	addq	%rsi, %r13
	addq	%rsi, %rdx
	addq	%rsi, %r14
	cmpq	-24(%rsp), %rdi
	je	 .L0
.L3:
	movq	%rdi, -16(%rsp)
	imulq	%r11, %rdi
	leaq	(%rdi,%rax), %rsi
	movq	-120(%rsp), %r8
	leaq	(%r8,%rsi,4), %r9
	movq	%rdi, %rbx
	movq	%rdi, -96(%rsp)
	leaq	(%rdi,%r11), %rbx
	leaq	(%r8,%rbx,4), %r8
	movq	-112(%rsp), %rdi
	leaq	(%rdi,%rsi,4), %rsi
	leaq	(%rdi,%rbx,4), %rbx
	cmpq	%rbx, %r9
	setb	%dil
	cmpq	%r8, %rsi
	setb	%bl
	andb	%dil, %bl
	movb	%bl, -40(%rsp)
	xorl	%r8d, %r8d
	jmp	 .L4
	nopw	(%rax,%rax)
.L7:
	addl	-104(%rsp), %r8d
	cmpl	-100(%rsp), %r8d
	jae	 .L5
.L4:
	xorl	%edi, %edi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movl	-28(%rbp,%rdi,4), %ebx
	addl	%ebx, -28(%r15,%rdi,4)
	movl	-24(%rbp,%rdi,4), %ebx
	addl	%ebx, -24(%r15,%rdi,4)
	movl	-20(%rbp,%rdi,4), %ebx
	addl	%ebx, -20(%r15,%rdi,4)
	movl	-16(%rbp,%rdi,4), %ebx
	addl	%ebx, -16(%r15,%rdi,4)
	movl	-12(%rbp,%rdi,4), %ebx
	addl	%ebx, -12(%r15,%rdi,4)
	movl	-8(%rbp,%rdi,4), %ebx
	addl	%ebx, -8(%r15,%rdi,4)
	movl	-4(%rbp,%rdi,4), %ebx
	addl	%ebx, -4(%r15,%rdi,4)
	movl	(%rbp,%rdi,4), %ebx
	addl	%ebx, (%r15,%rdi,4)
	addq	$8, %rdi
	cmpq	%rax, %rdi
	jb	 .L6
	cmpl	%ecx, %r10d
	jae	 .L7
	cmpq	$8, -88(%rsp)
	setb	%bl
	orb	-40(%rsp), %bl
	movq	%rax, %rbx
	jne	 .L8
	cmpq	$8, -56(%rsp)
	jae	 .L9
	xorl	%edi, %edi
	jmp	 .L10
.L9:
	movq	-8(%rsp), %r9
	xorl	%edi, %edi
	nop
.L11:
	movdqu	-48(%r13,%rdi,4), %xmm0
	movdqu	-32(%r13,%rdi,4), %xmm1
	movdqu	-48(%r12,%rdi,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-32(%r12,%rdi,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	-16(%r12,%rdi,4), %xmm1
	movdqu	(%r12,%rdi,4), %xmm3
	movdqu	%xmm2, -48(%r12,%rdi,4)
	movdqu	%xmm0, -32(%r12,%rdi,4)
	movdqu	-16(%r13,%rdi,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	(%r13,%rdi,4), %xmm1
	paddd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%r12,%rdi,4)
	movdqu	%xmm1, (%r12,%rdi,4)
	addq	$16, %rdi
	addq	$-2, %r9
	jne	 .L11
.L10:
	testb	$1, -64(%rsp)
	je	 .L12
	addq	%rax, %rdi
	addq	-96(%rsp), %rdi
	movq	-112(%rsp), %rsi
	movdqu	(%rsi,%rdi,4), %xmm0
	movdqu	16(%rsi,%rdi,4), %xmm1
	movq	-120(%rsp), %rsi
	movdqu	(%rsi,%rdi,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rsi,%rdi,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, (%rsi,%rdi,4)
	movdqu	%xmm0, 16(%rsi,%rdi,4)
.L12:
	movq	-80(%rsp), %rbx
	movq	-72(%rsp), %rsi
	cmpq	%rsi, -88(%rsp)
	je	 .L7
.L8:
	movl	%r11d, %esi
	subl	%ebx, %esi
	movq	%rbx, %rdi
	testb	$1, %sil
	je	 .L13
	movq	-96(%rsp), %rsi
	leaq	(%rbx,%rsi), %r9
	movq	-112(%rsp), %rdi
	movl	(%rdi,%r9,4), %edi
	movq	-120(%rsp), %rsi
	addl	%edi, (%rsi,%r9,4)
	leaq	1(%rbx), %rdi
.L13:
	notq	%rbx
	cmpq	-48(%rsp), %rbx
	je	 .L7
	nop
.L14:
	movl	-4(%rdx,%rdi,4), %ebx
	addl	%ebx, -4(%r14,%rdi,4)
	movl	(%rdx,%rdi,4), %ebx
	addl	%ebx, (%r14,%rdi,4)
	addq	$2, %rdi
	cmpq	%rdi, %r11
	jne	 .L14
	jmp	 .L7
.L2:
	cmpl	%ecx, %r10d
	jae	 .L0
	movl	%r10d, %r12d
	movl	%ecx, %ecx
	movl	%edx, %eax
	movq	%rax, -72(%rsp)
	movq	%rcx, %rbp
	subq	%r12, %rbp
	leaq	-8(%rbp), %rax
	movq	%rax, -88(%rsp)
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movq	%rbp, %rax
	andq	$-8, %rax
	movq	%rax, -48(%rsp)
	addq	%r12, %rax
	movq	%rax, -96(%rsp)
	movq	%rdx, %rax
	movq	%rdx, -40(%rsp)
	andq	$-2, %rdx
	movq	%rdx, -56(%rsp)
	movq	%rcx, %r8
	negq	%r8
	movq	-120(%rsp), %rdx
	leaq	(%rdx,%r12,4), %rbx
	addq	$48, %rbx
	leaq	(,%rcx,4), %rax
	movq	%rax, -80(%rsp)
	movq	-112(%rsp), %rax
	leaq	(%rax,%r12,4), %r10
	addq	$48, %r10
	leaq	4(%rax), %r15
	leaq	4(%rdx), %r11
	xorl	%r9d, %r9d
	movq	-120(%rsp), %r13
	jmp	 .L15
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L17:
	movq	-64(%rsp), %r9
	addq	$1, %r9
	movq	-80(%rsp), %rax
	addq	%rax, %rbx
	addq	%rax, %r10
	addq	%rax, %r15
	addq	%rax, %r11
	cmpq	-72(%rsp), %r9
	je	 .L0
.L15:
	movq	%r9, -64(%rsp)
	imulq	%rcx, %r9
	leaq	(%r9,%r12), %rdx
	movq	-120(%rsp), %rax
	leaq	(%rax,%rdx,4), %rsi
	leaq	(%r9,%rcx), %rdi
	leaq	(%rax,%rdi,4), %r14
	movq	-112(%rsp), %rax
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rax,%rdi,4), %rdi
	cmpq	%rdi, %rsi
	setb	%sil
	cmpq	%r14, %rdx
	setb	%dl
	andb	%sil, %dl
	xorl	%r14d, %r14d
	jmp	 .L16
nopw	%cs:(%rax,%rax)
	nop
.L23:
	addl	-104(%rsp), %r14d
	cmpl	-100(%rsp), %r14d
	jae	 .L17
.L16:
	cmpq	$8, %rbp
	setb	%al
	orb	%dl, %al
	movq	%r12, %rsi
	jne	 .L18
	cmpq	$8, -88(%rsp)
	jae	 .L19
	xorl	%edi, %edi
	jmp	 .L20
	nopw	(%rax,%rax)
.L19:
	movq	-56(%rsp), %rsi
	xorl	%edi, %edi
	nopw	(%rax,%rax)
.L21:
	movdqu	-48(%r10,%rdi,4), %xmm0
	movdqu	-32(%r10,%rdi,4), %xmm1
	movdqu	-48(%rbx,%rdi,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	-32(%rbx,%rdi,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	-16(%rbx,%rdi,4), %xmm1
	movdqu	(%rbx,%rdi,4), %xmm3
	movdqu	%xmm2, -48(%rbx,%rdi,4)
	movdqu	%xmm0, -32(%rbx,%rdi,4)
	movdqu	-16(%r10,%rdi,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	(%r10,%rdi,4), %xmm1
	paddd	%xmm3, %xmm1
	movdqu	%xmm0, -16(%rbx,%rdi,4)
	movdqu	%xmm1, (%rbx,%rdi,4)
	addq	$16, %rdi
	addq	$-2, %rsi
	jne	 .L21
.L20:
	testb	$1, -40(%rsp)
	je	 .L22
	addq	%r12, %rdi
	addq	%r9, %rdi
	movq	-112(%rsp), %rax
	movdqu	(%rax,%rdi,4), %xmm0
	movdqu	16(%rax,%rdi,4), %xmm1
	movq	-120(%rsp), %rax
	movdqu	(%rax,%rdi,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	16(%rax,%rdi,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	%xmm2, (%rax,%rdi,4)
	movdqu	%xmm0, 16(%rax,%rdi,4)
.L22:
	movq	-96(%rsp), %rsi
	cmpq	-48(%rsp), %rbp
	je	 .L23
.L18:
	movl	%ecx, %eax
	subl	%esi, %eax
	movq	%rsi, %rdi
	testb	$1, %al
	je	 .L24
	leaq	(%rsi,%r9), %rax
	movq	-112(%rsp), %rdi
	movl	(%rdi,%rax,4), %edi
	addl	%edi, (%r13,%rax,4)
	leaq	1(%rsi), %rdi
.L24:
	notq	%rsi
	cmpq	%r8, %rsi
	je	 .L23
	nop
.L25:
	movl	-4(%r15,%rdi,4), %eax
	addl	%eax, -4(%r11,%rdi,4)
	movl	(%r15,%rdi,4), %eax
	addl	%eax, (%r11,%rdi,4)
	addq	$2, %rdi
	cmpq	%rdi, %rcx
	jne	 .L25
	jmp	 .L23