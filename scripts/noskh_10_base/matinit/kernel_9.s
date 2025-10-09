matinit:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testl	%esi, %esi
	jle	 .L0
	testl	%edx, %edx
	jle	 .L0
	movq	%rdi, %r9
	movl	%edx, %r15d
	movl	%edx, %r10d
	andl	$-8, %r10d
	movq	%r10, -56(%rsp)
	je	 .L1
	movabsq	$4611686018427387900, %rdi
	movl	%esi, %eax
	movq	%rax, -80(%rsp)
	cmpl	%edx, %r10d
	jae	 .L2
	movq	%r15, %rax
	subq	%r10, %rax
	leaq	-1(%r10), %rdx
	movq	%rdx, -64(%rsp)
	movq	%rdx, %rbp
	shrq	$3, %rbp
	addq	$1, %rbp
	leaq	-8(%rax), %rsi
	movq	%rsi, -16(%rsp)
	shrq	$3, %rsi
	addq	$1, %rsi
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%ebp, %edx
	andl	$3, %edx
	movq	%rdx, -88(%rsp)
	andq	%rdi, %rbp
	movq	%rbp, -8(%rsp)
	movq	%rax, -96(%rsp)
	andq	$-8, %rax
	movq	%rax, -24(%rsp)
	addq	%r10, %rax
	movq	%rax, -32(%rsp)
	movl	%esi, %r13d
	andl	$3, %r13d
	andq	%rdi, %rsi
	movq	%rsi, -48(%rsp)
	leaq	112(%r9), %rbp
	leaq	(,%r15,4), %rax
	movq	%rax, -72(%rsp)
	leaq	112(%r9,%r10,4), %r11
	leaq	(%r9,%r10,4), %r12
	addq	$16, %r12
	leaq	(%r9,%r10,4), %r14
	movq	%r13, -40(%rsp)
	shlq	$5, %r13
	xorl	%r10d, %r10d
	movq	%r9, %rdi
	jmp	 .L3
	nopw	(%rax,%rax)
.L15:
	addq	$1, %r10
	movq	-72(%rsp), %rax
	addq	%rax, %rbp
	addq	%rax, %rdi
	addq	%rax, %r11
	addq	%rax, %r12
	addq	%rax, %r14
	cmpq	-80(%rsp), %r10
	je	 .L0
.L3:
	cmpq	$24, -64(%rsp)
	jae	 .L4
	xorl	%esi, %esi
	jmp	 .L5
	nop
.L4:
	movq	-8(%rsp), %r8
	xorl	%esi, %esi
	nopw	(%rax,%rax)
.L6:
	movdqu	%xmm0, -112(%rbp,%rsi,4)
	movdqu	%xmm0, -96(%rbp,%rsi,4)
	movdqu	%xmm0, -80(%rbp,%rsi,4)
	movdqu	%xmm0, -64(%rbp,%rsi,4)
	movdqu	%xmm0, -48(%rbp,%rsi,4)
	movdqu	%xmm0, -32(%rbp,%rsi,4)
	movdqu	%xmm0, -16(%rbp,%rsi,4)
	movdqu	%xmm0, (%rbp,%rsi,4)
	addq	$32, %rsi
	addq	$-4, %r8
	jne	 .L6
.L5:
	cmpq	$0, -88(%rsp)
	je	 .L7
	movq	%r10, %rdx
	imulq	%r15, %rdx
	leaq	(%r9,%rdx,4), %rdx
	movq	-88(%rsp), %rbx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L8:
	leaq	(,%rsi,4), %rax
	movdqu	%xmm0, (%rdi,%rsi,4)
	orq	$16, %rax
	movdqu	%xmm0, (%rdx,%rax)
	addq	$8, %rsi
	addq	$-1, %rbx
	jne	 .L8
.L7:
	movq	-56(%rsp), %rdx
	cmpq	$8, -96(%rsp)
	jb	 .L9
	cmpq	$24, -16(%rsp)
	jae	 .L10
	xorl	%esi, %esi
	jmp	 .L11
	nopl	(%rax)
.L10:
	movq	-48(%rsp), %rdx
	xorl	%esi, %esi
	nopw	(%rax,%rax)
.L12:
	movdqu	%xmm0, -112(%r11,%rsi,4)
	movdqu	%xmm0, -96(%r11,%rsi,4)
	movdqu	%xmm0, -80(%r11,%rsi,4)
	movdqu	%xmm0, -64(%r11,%rsi,4)
	movdqu	%xmm0, -48(%r11,%rsi,4)
	movdqu	%xmm0, -32(%r11,%rsi,4)
	movdqu	%xmm0, -16(%r11,%rsi,4)
	movdqu	%xmm0, (%r11,%rsi,4)
	addq	$32, %rsi
	addq	$-4, %rdx
	jne	 .L12
.L11:
	cmpq	$0, -40(%rsp)
	je	 .L13
	leaq	(%r12,%rsi,4), %rdx
	leaq	(%r14,%rsi,4), %rsi
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L14:
	movdqu	%xmm0, (%rsi,%rbx)
	movdqu	%xmm0, (%rdx,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r13
	jne	 .L14
.L13:
	movq	-32(%rsp), %rdx
	movq	-24(%rsp), %rax
	cmpq	%rax, -96(%rsp)
	je	 .L15
	nopl	(%rax,%rax)
.L9:
	movl	%ecx, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%r15, %rdx
	jb	 .L9
	jmp	 .L15
.L1:
	cmpl	%edx, %r10d
	jae	 .L0
	movl	%esi, %r13d
	movq	%r15, %r8
	movq	-56(%rsp), %rdx
	subq	%rdx, %r8
	leaq	-8(%r8), %rax
	movq	%rax, -80(%rsp)
	shrq	$3, %rax
	addq	$1, %rax
	movq	%r8, %rsi
	andq	$-8, %rsi
	movq	%rsi, -88(%rsp)
	addq	%rdx, %rsi
	movq	%rsi, -96(%rsp)
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%eax, %r12d
	andl	$3, %r12d
	andq	$-4, %rax
	movq	%rax, -72(%rsp)
	leaq	(%r9,%rdx,4), %rdi
	addq	$112, %rdi
	movq	%r15, %rax
	shlq	$2, %rax
	leaq	(%r9,%rdx,4), %r10
	addq	$16, %r10
	leaq	(%r9,%rdx,4), %rdx
	movq	%r12, -64(%rsp)
	shlq	$5, %r12
	xorl	%r11d, %r11d
	jmp	 .L16
	nop
.L23:
	addq	$1, %r11
	addq	%rax, %rdi
	addq	%rax, %r10
	addq	%rax, %rdx
	addq	%rax, %r9
	cmpq	%r13, %r11
	je	 .L0
.L16:
	movq	-56(%rsp), %rsi
	cmpq	$8, %r8
	jb	 .L17
	cmpq	$24, -80(%rsp)
	jae	 .L18
	xorl	%r14d, %r14d
	jmp	 .L19
nopw	%cs:(%rax,%rax)
	nop
.L18:
	movq	-72(%rsp), %rsi
	xorl	%r14d, %r14d
	nopl	(%rax,%rax)
.L20:
	movdqu	%xmm0, -112(%rdi,%r14,4)
	movdqu	%xmm0, -96(%rdi,%r14,4)
	movdqu	%xmm0, -80(%rdi,%r14,4)
	movdqu	%xmm0, -64(%rdi,%r14,4)
	movdqu	%xmm0, -48(%rdi,%r14,4)
	movdqu	%xmm0, -32(%rdi,%r14,4)
	movdqu	%xmm0, -16(%rdi,%r14,4)
	movdqu	%xmm0, (%rdi,%r14,4)
	addq	$32, %r14
	addq	$-4, %rsi
	jne	 .L20
.L19:
	cmpq	$0, -64(%rsp)
	je	 .L21
	leaq	(%r10,%r14,4), %rsi
	leaq	(%rdx,%r14,4), %rbx
	xorl	%ebp, %ebp
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L22:
	movdqu	%xmm0, (%rbx,%rbp)
	movdqu	%xmm0, (%rsi,%rbp)
	addq	$32, %rbp
	cmpq	%rbp, %r12
	jne	 .L22
.L21:
	movq	-96(%rsp), %rsi
	cmpq	-88(%rsp), %r8
	je	 .L23
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L17:
	movl	%ecx, (%r9,%rsi,4)
	addq	$1, %rsi
	cmpq	%r15, %rsi
	jb	 .L17
	jmp	 .L23
.L2:
	addq	$-1, %r10
	movq	%r10, %r14
	shrq	$3, %r10
	addq	$1, %r10
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%r10d, %r8d
	andl	$3, %r8d
	andq	%rdi, %r10
	leaq	112(%r9), %rdi
	leaq	(,%r15,4), %r11
	xorl	%ebx, %ebx
	movq	%r9, %rsi
	jmp	 .L24
	nopw	(%rax,%rax)
.L28:
	addq	$1, %rbx
	addq	%r11, %rdi
	addq	%r11, %rsi
	cmpq	-80(%rsp), %rbx
	je	 .L0
.L24:
	cmpq	$24, %r14
	jae	 .L25
	xorl	%edx, %edx
	jmp	 .L26
	nop
.L25:
	movq	%r10, %rcx
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nop
.L27:
	movdqu	%xmm0, -112(%rdi,%rdx,4)
	movdqu	%xmm0, -96(%rdi,%rdx,4)
	movdqu	%xmm0, -80(%rdi,%rdx,4)
	movdqu	%xmm0, -64(%rdi,%rdx,4)
	movdqu	%xmm0, -48(%rdi,%rdx,4)
	movdqu	%xmm0, -32(%rdi,%rdx,4)
	movdqu	%xmm0, -16(%rdi,%rdx,4)
	movdqu	%xmm0, (%rdi,%rdx,4)
	addq	$32, %rdx
	addq	$-4, %rcx
	jne	 .L27
.L26:
	testq	%r8, %r8
	je	 .L28
	movq	%rbx, %rax
	imulq	%r15, %rax
	leaq	(%r9,%rax,4), %rcx
	movq	%r8, %rbp
	nopl	(%rax)
.L29:
	leaq	(,%rdx,4), %rax
	movdqu	%xmm0, (%rsi,%rdx,4)
	orq	$16, %rax
	movdqu	%xmm0, (%rcx,%rax)
	addq	$8, %rdx
	addq	$-1, %rbp
	jne	 .L29
	jmp	 .L28
.L0:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq