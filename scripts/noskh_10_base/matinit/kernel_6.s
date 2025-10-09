matinit:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdx, -104(%rsp)
	testl	%esi, %esi
	jle	 .L0
	cmpl	$0, -104(%rsp)
	jle	 .L0
	movabsq	$4611686018427387900, %rbx
	movq	-104(%rsp), %rbp
	leal	7(%rbp), %edx
	andl	$-8, %edx
	movl	%ebp, %eax
	movl	%esi, %esi
	movq	%rsi, -96(%rsp)
	cmpl	%ebp, %edx
	jbe	 .L1
	movslq	%edx, %rsi
	movq	%rsi, %r8
	subq	%rax, %r8
	movl	%eax, %edx
	andl	$-8, %edx
	movq	%rdx, -16(%rsp)
	addq	$-8, %rdx
	movq	%rdx, -24(%rsp)
	shrq	$3, %rdx
	addq	$1, %rdx
	leaq	-8(%r8), %rbp
	movq	%rbp, -32(%rsp)
	shrq	$3, %rbp
	addq	$1, %rbp
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%edx, %r13d
	andl	$3, %r13d
	andq	%rbx, %rdx
	movq	%rdx, -80(%rsp)
	movq	%r8, %rdx
	andq	$-8, %rdx
	movq	%rdx, -48(%rsp)
	addq	%rax, %rdx
	movq	%rdx, -56(%rsp)
	movl	%ebp, %r15d
	andl	$3, %r15d
	andq	%rbx, %rbp
	movq	%rbp, -88(%rsp)
	leaq	112(%rdi), %r14
	leaq	(,%rax,4), %r11
	movq	%r13, -40(%rsp)
	shlq	$5, %r13
	movq	%r15, -64(%rsp)
	shlq	$5, %r15
	leaq	16(%rdi), %r10
	leaq	(%rdi,%rax,4), %r12
	addq	$112, %r12
	xorl	%ebx, %ebx
	movq	%rax, %r9
	movq	%r10, -72(%rsp)
	movq	%r8, -8(%rsp)
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L17:
	addq	$1, %rbx
	addq	%r11, %r14
	addq	%r11, %r10
	addq	%r11, %rdi
	addq	%r11, %r12
	addq	%rax, %r9
	cmpq	-96(%rsp), %rbx
	je	 .L0
.L2:
	cmpl	$8, -104(%rsp)
	jae	 .L3
	xorl	%edx, %edx
	jmp	 .L4
	nopl	(%rax)
.L3:
	cmpq	$24, -24(%rsp)
	jae	 .L5
	xorl	%ebp, %ebp
	jmp	 .L6
	nopl	(%rax)
.L5:
	movq	-80(%rsp), %rdx
	xorl	%ebp, %ebp
	nopw	(%rax,%rax)
.L7:
	movdqu	%xmm0, -112(%r14,%rbp,4)
	movdqu	%xmm0, -96(%r14,%rbp,4)
	movdqu	%xmm0, -80(%r14,%rbp,4)
	movdqu	%xmm0, -64(%r14,%rbp,4)
	movdqu	%xmm0, -48(%r14,%rbp,4)
	movdqu	%xmm0, -32(%r14,%rbp,4)
	movdqu	%xmm0, -16(%r14,%rbp,4)
	movdqu	%xmm0, (%r14,%rbp,4)
	addq	$32, %rbp
	addq	$-4, %rdx
	jne	 .L7
.L6:
	cmpq	$0, -40(%rsp)
	je	 .L8
	leaq	(%r10,%rbp,4), %rdx
	xorl	%ebp, %ebp
	nop
.L9:
	movdqu	%xmm0, -16(%rdx,%rbp)
	movdqu	%xmm0, (%rdx,%rbp)
	addq	$32, %rbp
	cmpq	%rbp, %r13
	jne	 .L9
.L8:
	movq	-16(%rsp), %rbp
	movq	%rbp, %rdx
	cmpq	%rax, %rbp
	je	 .L10
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movl	%ecx, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	 .L4
.L10:
	movq	%rax, %rdx
	cmpq	$8, %r8
	jb	 .L11
	cmpq	$24, -32(%rsp)
	jae	 .L12
	xorl	%r8d, %r8d
	jmp	 .L13
nopw	%cs:(%rax,%rax)
.L12:
	movq	-88(%rsp), %rdx
	xorl	%r8d, %r8d
	nopl	(%rax,%rax)
.L14:
	movdqu	%xmm0, -112(%r12,%r8,4)
	movdqu	%xmm0, -96(%r12,%r8,4)
	movdqu	%xmm0, -80(%r12,%r8,4)
	movdqu	%xmm0, -64(%r12,%r8,4)
	movdqu	%xmm0, -48(%r12,%r8,4)
	movdqu	%xmm0, -32(%r12,%r8,4)
	movdqu	%xmm0, -16(%r12,%r8,4)
	movdqu	%xmm0, (%r12,%r8,4)
	addq	$32, %r8
	addq	$-4, %rdx
	jne	 .L14
.L13:
	cmpq	$0, -64(%rsp)
	je	 .L15
	addq	%r9, %r8
	movq	-72(%rsp), %rdx
	leaq	(%rdx,%r8,4), %rdx
	xorl	%ebp, %ebp
	nopw	(%rax,%rax)
.L16:
	movdqu	%xmm0, -16(%rdx,%rbp)
	movdqu	%xmm0, (%rdx,%rbp)
	addq	$32, %rbp
	cmpq	%rbp, %r15
	jne	 .L16
.L15:
	movq	-56(%rsp), %rdx
	movq	-8(%rsp), %r8
	cmpq	-48(%rsp), %r8
	je	 .L17
	nopl	(%rax)
.L11:
	movl	%ecx, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %rsi
	jne	 .L11
	jmp	 .L17
.L1:
	movl	%eax, %r14d
	andl	$-8, %r14d
	leaq	-8(%r14), %r10
	movq	%r10, %r9
	shrq	$3, %r9
	addq	$1, %r9
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%r9d, %r11d
	andl	$3, %r11d
	andq	%rbx, %r9
	leaq	112(%rdi), %rbp
	leaq	(,%rax,4), %r15
	leaq	16(%rdi), %r12
	movq	%r11, %rbx
	shlq	$5, %rbx
	xorl	%r8d, %r8d
	jmp	 .L18
nopw	%cs:(%rax,%rax)
.L26:
	addq	$1, %r8
	addq	%r15, %rbp
	addq	%r15, %r12
	addq	%r15, %rdi
	cmpq	-96(%rsp), %r8
	je	 .L0
.L18:
	cmpl	$8, -104(%rsp)
	jae	 .L19
	xorl	%edx, %edx
	jmp	 .L20
nopw	%cs:(%rax,%rax)
.L19:
	cmpq	$24, %r10
	jae	 .L21
	xorl	%edx, %edx
	jmp	 .L22
	nopw	(%rax,%rax)
.L21:
	movq	%r9, %rsi
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nop
.L23:
	movdqu	%xmm0, -112(%rbp,%rdx,4)
	movdqu	%xmm0, -96(%rbp,%rdx,4)
	movdqu	%xmm0, -80(%rbp,%rdx,4)
	movdqu	%xmm0, -64(%rbp,%rdx,4)
	movdqu	%xmm0, -48(%rbp,%rdx,4)
	movdqu	%xmm0, -32(%rbp,%rdx,4)
	movdqu	%xmm0, -16(%rbp,%rdx,4)
	movdqu	%xmm0, (%rbp,%rdx,4)
	addq	$32, %rdx
	addq	$-4, %rsi
	jne	 .L23
.L22:
	testq	%r11, %r11
	je	 .L24
	leaq	(%r12,%rdx,4), %rdx
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nop
.L25:
	movdqu	%xmm0, -16(%rdx,%rsi)
	movdqu	%xmm0, (%rdx,%rsi)
	addq	$32, %rsi
	cmpq	%rsi, %rbx
	jne	 .L25
.L24:
	movq	%r14, %rdx
	cmpq	%rax, %r14
	je	 .L26
.L20:
	movl	%ecx, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	 .L20
	jmp	 .L26
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq