matsub:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdx, -112(%rsp)
	movq	%rsi, -120(%rsp)
	testl	%ecx, %ecx
	jle	 .L0
	testl	%r8d, %r8d
	jle	 .L0
	movq	%rdi, %r12
	leal	-1(%rcx), %eax
	cmpl	$2, %ecx
	jb	 .L1
	movl	%eax, %eax
	cmpq	$3, %rax
	movl	$2, %r9d
	cmovaeq	%rax, %r9
	leaq	1(%r9), %rdx
	andq	$-2, %rdx
	movq	%rdx, -32(%rsp)
	addq	$-1, %r9
	movq	%r9, %rdx
	shrq	%rdx
	leaq	1(%rdx), %rsi
	movabsq	$9223372036854775806, %rdi
	movl	%ecx, %ebx
	movl	%r8d, %ebp
	movq	%rbp, -16(%rsp)
	testb	$1, %cl
	movq	%r12, -96(%rsp)
	movq	%r9, -104(%rsp)
	movq	%rbx, -24(%rsp)
	movq	%rsi, -40(%rsp)
	jne	 .L2
	addq	$-1, %rdx
	movq	%rdx, -64(%rsp)
	shrq	%rdx
	addq	$1, %rdx
	andq	%rsi, %rdi
	movq	%rdi, -72(%rsp)
	leaq	(%rdi,%rdi), %rcx
	movq	%rcx, -80(%rsp)
	movq	%rdx, %rcx
	movq	%rdx, -56(%rsp)
	andq	$-2, %rdx
	movq	%rdx, -88(%rsp)
	leaq	16(%r12), %rbp
	leaq	(,%rbx,4), %r13
	movq	-112(%rsp), %r10
	leaq	16(%r10), %rcx
	movq	-120(%rsp), %r11
	leaq	16(%r11), %rdx
	leaq	4(%r12), %rbx
	xorl	%r8d, %r8d
	jmp	 .L3
	nopl	(%rax,%rax)
.L6:
	addq	$1, %r8
	addq	%r13, %rbp
	addq	%r13, %rcx
	addq	%r13, %rdx
	addq	%r13, %r10
	addq	%r13, %rbx
	addq	%r13, %r11
	cmpq	-16(%rsp), %r8
	je	 .L0
.L3:
	cmpq	$2, %r9
	jae	 .L4
	xorl	%esi, %esi
	nopl	(%rax)
.L5:
	movl	(%r11,%rsi,4), %edi
	subl	(%r10,%rsi,4), %edi
	movl	%edi, -4(%rbx,%rsi,4)
	movl	4(%r11,%rsi,4), %edi
	subl	4(%r10,%rsi,4), %edi
	movl	%edi, (%rbx,%rsi,4)
	addq	$2, %rsi
	cmpq	%rax, %rsi
	jb	 .L5
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movq	%r8, %r15
	imulq	-24(%rsp), %r15
	movq	-32(%rsp), %rsi
	addq	%r15, %rsi
	leaq	(%r12,%r15,4), %r9
	leaq	(%r12,%rsi,4), %r12
	movq	-112(%rsp), %rdi
	leaq	(%rdi,%rsi,4), %r14
	leaq	(%rdi,%r15,4), %rdi
	movq	%rdi, -48(%rsp)
	movq	-120(%rsp), %rdi
	leaq	(%rdi,%rsi,4), %rsi
	leaq	(%rdi,%r15,4), %rdi
	cmpq	%rsi, %r9
	setb	%sil
	cmpq	%r12, %rdi
	setb	%dil
	cmpq	%r14, %r9
	setb	%r14b
	cmpq	%r12, -48(%rsp)
	setb	%r9b
	testb	%dil, %sil
	jne	 .L7
	movl	$0, %esi
	andb	%r9b, %r14b
	movq	-96(%rsp), %r12
	movq	-104(%rsp), %r9
	jne	 .L5
	cmpq	$2, -64(%rsp)
	jae	 .L8
	xorl	%r14d, %r14d
	jmp	 .L9
.L7:
	xorl	%esi, %esi
	movq	-96(%rsp), %r12
	movq	-104(%rsp), %r9
	jmp	 .L5
.L8:
	movq	-88(%rsp), %rsi
	xorl	%r14d, %r14d
	nopl	(%rax)
.L10:
	movdqu	-16(%rdx,%r14,8), %xmm0
	movdqu	-16(%rcx,%r14,8), %xmm1
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, -16(%rbp,%r14,8)
	movdqu	(%rdx,%r14,8), %xmm0
	movdqu	(%rcx,%r14,8), %xmm1
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, (%rbp,%r14,8)
	addq	$4, %r14
	addq	$-2, %rsi
	jne	 .L10
.L9:
	testb	$1, -56(%rsp)
	je	 .L11
	leaq	(%r15,%r14,2), %rsi
	movq	-120(%rsp), %rdi
	movdqu	(%rdi,%rsi,4), %xmm0
	movq	-112(%rsp), %rdi
	movdqu	(%rdi,%rsi,4), %xmm1
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, (%r12,%rsi,4)
.L11:
	movq	-80(%rsp), %rsi
	movq	-72(%rsp), %rdi
	cmpq	%rdi, -40(%rsp)
	jne	 .L5
	jmp	 .L6
.L1:
	testb	$1, %cl
	je	 .L0
	movl	%ecx, %r9d
	movl	%eax, %r14d
	movl	%r8d, %r11d
	cmpl	$1, %r8d
	jne	 .L12
	xorl	%esi, %esi
	jmp	 .L13
.L2:
	addq	$-1, %rdx
	movq	%rdx, -64(%rsp)
	shrq	%rdx
	addq	$1, %rdx
	andq	%rsi, %rdi
	movq	%rdi, -72(%rsp)
	leaq	(%rdi,%rdi), %rcx
	movq	%rcx, -88(%rsp)
	movq	%rdx, %rcx
	movq	%rdx, -80(%rsp)
	andq	$-2, %rdx
	movq	%rdx, -8(%rsp)
	leaq	16(%r12), %rbp
	leaq	(,%rbx,4), %r13
	movq	-112(%rsp), %rdx
	leaq	16(%rdx), %r8
	movq	-120(%rsp), %rsi
	leaq	16(%rsi), %r14
	leaq	4(%r12), %r15
	xorl	%r10d, %r10d
	jmp	 .L14
	nopl	(%rax,%rax)
.L17:
	addq	%rax, %r11
	movq	-120(%rsp), %rcx
	movl	(%rcx,%r11,4), %ecx
	movq	-112(%rsp), %rdi
	subl	(%rdi,%r11,4), %ecx
	movl	%ecx, (%r12,%r11,4)
	addq	$1, %r10
	addq	%r13, %rbp
	addq	%r13, %r8
	addq	%r13, %r14
	addq	%r13, %rdx
	addq	%r13, %r15
	addq	%r13, %rsi
	cmpq	-16(%rsp), %r10
	je	 .L0
.L14:
	movq	%r10, %r11
	imulq	-24(%rsp), %r11
	cmpq	$2, %r9
	jae	 .L15
	xorl	%ebx, %ebx
	nopl	(%rax,%rax)
.L16:
	movl	(%rsi,%rbx,4), %ecx
	subl	(%rdx,%rbx,4), %ecx
	movl	%ecx, -4(%r15,%rbx,4)
	movl	4(%rsi,%rbx,4), %ecx
	subl	4(%rdx,%rbx,4), %ecx
	movl	%ecx, (%r15,%rbx,4)
	addq	$2, %rbx
	cmpq	%rax, %rbx
	jb	 .L16
	jmp	 .L17
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L15:
	movq	-32(%rsp), %rcx
	addq	%r11, %rcx
	leaq	(%r12,%r11,4), %rdi
	leaq	(%r12,%rcx,4), %r12
	movq	-112(%rsp), %r9
	leaq	(%r9,%rcx,4), %rbx
	movq	%rbx, -56(%rsp)
	leaq	(%r9,%r11,4), %rbx
	movq	%rbx, -48(%rsp)
	movq	-120(%rsp), %r9
	leaq	(%r9,%rcx,4), %rcx
	leaq	(%r9,%r11,4), %r9
	cmpq	%rcx, %rdi
	setb	%bl
	cmpq	%r12, %r9
	setb	%r9b
	cmpq	-56(%rsp), %rdi
	setb	%cl
	cmpq	%r12, -48(%rsp)
	setb	%dil
	testb	%r9b, %bl
	jne	 .L18
	movl	$0, %ebx
	andb	%dil, %cl
	movq	-96(%rsp), %r12
	movq	-104(%rsp), %r9
	jne	 .L16
	cmpq	$2, -64(%rsp)
	jae	 .L19
	xorl	%ebx, %ebx
	jmp	 .L20
.L18:
	xorl	%ebx, %ebx
	movq	-96(%rsp), %r12
	movq	-104(%rsp), %r9
	jmp	 .L16
.L19:
	movq	-8(%rsp), %rcx
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L21:
	movdqu	-16(%r14,%rbx,8), %xmm0
	movdqu	-16(%r8,%rbx,8), %xmm1
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, -16(%rbp,%rbx,8)
	movdqu	(%r14,%rbx,8), %xmm0
	movdqu	(%r8,%rbx,8), %xmm1
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, (%rbp,%rbx,8)
	addq	$4, %rbx
	addq	$-2, %rcx
	jne	 .L21
.L20:
	testb	$1, -80(%rsp)
	je	 .L22
	leaq	(%r11,%rbx,2), %rcx
	movq	-120(%rsp), %rdi
	movdqu	(%rdi,%rcx,4), %xmm0
	movq	-112(%rsp), %rdi
	movdqu	(%rdi,%rcx,4), %xmm1
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, (%r12,%rcx,4)
.L22:
	movq	-88(%rsp), %rbx
	movq	-72(%rsp), %rcx
	cmpq	%rcx, -40(%rsp)
	jne	 .L16
	jmp	 .L17
.L12:
	movl	%r11d, %r15d
	andl	$-2, %r15d
	leaq	(%r9,%r14), %rax
	leaq	(%r12,%rax,4), %r8
	leaq	(,%r9,8), %r13
	movq	-112(%rsp), %rdx
	leaq	(%rdx,%rax,4), %rbp
	movq	-120(%rsp), %rsi
	leaq	(%rsi,%rax,4), %rcx
	leaq	(%rsi,%r14,4), %rbx
	leaq	(%rdx,%r14,4), %rdx
	leaq	(%r12,%r14,4), %rax
	xorl	%r10d, %r10d
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nop
.L23:
	movl	(%rbx,%r10), %edi
	subl	(%rdx,%r10), %edi
	movl	%edi, (%rax,%r10)
	movl	(%rcx,%r10), %edi
	subl	(%rbp,%r10), %edi
	movl	%edi, (%r8,%r10)
	addq	$2, %rsi
	addq	%r13, %r10
	cmpq	%rsi, %r15
	jne	 .L23
.L13:
	testb	$1, %r11b
	je	 .L0
	imulq	%r9, %rsi
	addq	%r14, %rsi
	movq	-120(%rsp), %rax
	movl	(%rax,%rsi,4), %eax
	movq	-112(%rsp), %rcx
	subl	(%rcx,%rsi,4), %eax
	movl	%eax, (%r12,%rsi,4)
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq