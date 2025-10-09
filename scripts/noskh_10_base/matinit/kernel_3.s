matinit:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movl	%edx, -68(%rsp)
	testl	%esi, %esi
	jle	 .L0
	cmpl	$0, -68(%rsp)
	jle	 .L0
	movabsq	$4611686018427387900, %rbx
	movl	-68(%rsp), %edx
	movl	%edx, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %ecx
	movl	%edx, %eax
	movl	%esi, %r9d
	leaq	-1(%rcx), %r11
	movq	%r11, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movq	%rdx, -8(%rsp)
	andq	%rbx, %rdx
	leaq	-4(%rdx), %rsi
	movq	%rsi, -24(%rsp)
	shrq	$2, %rsi
	addq	$1, %rsi
	movq	%rdx, -16(%rsp)
	leaq	(,%rdx,8), %rdx
	movq	%rdx, -32(%rsp)
	movl	%esi, %r13d
	andl	$3, %r13d
	andq	$-4, %rsi
	movq	%rsi, -64(%rsp)
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	384(%rdi), %r10
	leaq	(,%rax,4), %rdx
	movq	%r13, -40(%rsp)
	shlq	$7, %r13
	leaq	16(%rdi), %r8
	xorl	%r15d, %r15d
	movq	%r9, -48(%rsp)
	movq	%r11, -56(%rsp)
	jmp	 .L2
	nopl	(%rax)
.L11:
	addq	$1, %r15
	addq	%rdx, %r10
	addq	%rdx, %rdi
	addq	%rdx, %r8
	cmpq	%r9, %r15
	je	 .L0
.L2:
	cmpq	$24, %r11
	jae	 .L3
	xorl	%r12d, %r12d
	jmp	 .L4
nopw	%cs:(%rax,%rax)
	nop
.L3:
	cmpq	$12, -24(%rsp)
	jae	 .L5
	xorl	%esi, %esi
	jmp	 .L6
	nop
.L5:
	movq	-64(%rsp), %rbp
	movq	%r10, %rbx
	xorl	%esi, %esi
	nopw	(%rax,%rax)
.L7:
	movups	%xmm1, -384(%rbx)
	movups	%xmm1, -368(%rbx)
	movups	%xmm1, -352(%rbx)
	movups	%xmm1, -336(%rbx)
	movups	%xmm1, -320(%rbx)
	movups	%xmm1, -304(%rbx)
	movups	%xmm1, -288(%rbx)
	movups	%xmm1, -272(%rbx)
	movups	%xmm1, -256(%rbx)
	movups	%xmm1, -240(%rbx)
	movups	%xmm1, -224(%rbx)
	movups	%xmm1, -208(%rbx)
	movups	%xmm1, -192(%rbx)
	movups	%xmm1, -176(%rbx)
	movups	%xmm1, -160(%rbx)
	movups	%xmm1, -144(%rbx)
	movups	%xmm1, -128(%rbx)
	movups	%xmm1, -112(%rbx)
	movups	%xmm1, -96(%rbx)
	movups	%xmm1, -80(%rbx)
	movups	%xmm1, -64(%rbx)
	movups	%xmm1, -48(%rbx)
	movups	%xmm1, -32(%rbx)
	movups	%xmm1, -16(%rbx)
	movups	%xmm1, (%rbx)
	movups	%xmm1, 16(%rbx)
	movups	%xmm1, 32(%rbx)
	movups	%xmm1, 48(%rbx)
	movups	%xmm1, 64(%rbx)
	movups	%xmm1, 80(%rbx)
	movups	%xmm1, 96(%rbx)
	movups	%xmm1, 112(%rbx)
	addq	$16, %rsi
	addq	$512, %rbx
	addq	$-4, %rbp
	jne	 .L7
.L6:
	cmpq	$0, -40(%rsp)
	je	 .L8
	shlq	$5, %rsi
	addq	%rdi, %rsi
	xorl	%ebp, %ebp
nopw	%cs:(%rax,%rax)
	nop
.L9:
	movups	%xmm1, (%rsi,%rbp)
	movups	%xmm1, 16(%rsi,%rbp)
	movups	%xmm1, 32(%rsi,%rbp)
	movups	%xmm1, 48(%rsi,%rbp)
	movups	%xmm1, 64(%rsi,%rbp)
	movups	%xmm1, 80(%rsi,%rbp)
	movups	%xmm1, 96(%rsi,%rbp)
	movups	%xmm1, 112(%rsi,%rbp)
	subq	$-128, %rbp
	cmpq	%rbp, %r13
	jne	 .L9
.L8:
	movq	-32(%rsp), %r12
	movq	-16(%rsp), %rsi
	cmpq	%rsi, -8(%rsp)
	je	 .L10
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movups	%xmm1, (%rdi,%r12,4)
	movups	%xmm1, 16(%rdi,%r12,4)
	addq	$8, %r12
	cmpq	%rcx, %r12
	jb	 .L4
.L10:
	cmpl	-68(%rsp), %r12d
	jge	 .L11
	movq	%rax, %rsi
	subq	%r12, %rsi
	cmpq	$8, %rsi
	jb	 .L12
	movq	%rsi, %r14
	andq	$-8, %r14
	leaq	-8(%r14), %rbp
	movq	%rbp, %rbx
	shrq	$3, %rbx
	addq	$1, %rbx
	movl	%ebx, %r11d
	andl	$3, %r11d
	cmpq	$24, %rbp
	jae	 .L13
	xorl	%ebp, %ebp
	jmp	 .L14
.L13:
	movabsq	$4611686018427387900, %rbp
	andq	%rbp, %rbx
	leaq	(%r8,%r12,4), %r9
	xorl	%ebp, %ebp
	nopl	(%rax)
.L15:
	movups	%xmm1, -16(%r9,%rbp,4)
	movups	%xmm1, (%r9,%rbp,4)
	movups	%xmm1, 16(%r9,%rbp,4)
	movups	%xmm1, 32(%r9,%rbp,4)
	movups	%xmm1, 48(%r9,%rbp,4)
	movups	%xmm1, 64(%r9,%rbp,4)
	movups	%xmm1, 80(%r9,%rbp,4)
	movups	%xmm1, 96(%r9,%rbp,4)
	addq	$32, %rbp
	addq	$-4, %rbx
	jne	 .L15
.L14:
	testq	%r11, %r11
	je	 .L16
	addq	%r12, %rbp
	leaq	(%r8,%rbp,4), %rbp
	shlq	$5, %r11
	xorl	%ebx, %ebx
	nopl	(%rax,%rax)
.L17:
	movups	%xmm1, -16(%rbp,%rbx)
	movups	%xmm1, (%rbp,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r11
	jne	 .L17
.L16:
	cmpq	%r14, %rsi
	movq	-48(%rsp), %r9
	movq	-56(%rsp), %r11
	je	 .L11
	addq	%r14, %r12
	nopl	(%rax)
.L12:
	movss	%xmm0, (%rdi,%r12,4)
	addq	$1, %r12
	cmpq	%r12, %rax
	jne	 .L12
	jmp	 .L11
.L1:
	movl	%edx, %eax
	movl	%esi, %r11d
	movl	%eax, %r14d
	andl	$-8, %r14d
	leaq	-8(%r14), %r9
	movq	%r9, %r8
	shrq	$3, %r8
	addq	$1, %r8
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movl	%r8d, %r10d
	andl	$3, %r10d
	andq	%rbx, %r8
	leaq	112(%rdi), %rbp
	leaq	(,%rax,4), %r15
	leaq	16(%rdi), %r12
	movq	%r10, %rsi
	shlq	$5, %rsi
	xorl	%ebx, %ebx
	jmp	 .L18
	nopl	(%rax,%rax)
.L26:
	addq	$1, %rbx
	addq	%r15, %rbp
	addq	%r15, %r12
	addq	%r15, %rdi
	cmpq	%r11, %rbx
	je	 .L0
.L18:
	cmpl	$8, -68(%rsp)
	jae	 .L19
	xorl	%ecx, %ecx
	jmp	 .L20
nopw	%cs:(%rax,%rax)
	nop
.L19:
	cmpq	$24, %r9
	jae	 .L21
	xorl	%ecx, %ecx
	jmp	 .L22
	nopw	(%rax,%rax)
.L21:
	movq	%r8, %rdx
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L23:
	movups	%xmm1, -112(%rbp,%rcx,4)
	movups	%xmm1, -96(%rbp,%rcx,4)
	movups	%xmm1, -80(%rbp,%rcx,4)
	movups	%xmm1, -64(%rbp,%rcx,4)
	movups	%xmm1, -48(%rbp,%rcx,4)
	movups	%xmm1, -32(%rbp,%rcx,4)
	movups	%xmm1, -16(%rbp,%rcx,4)
	movups	%xmm1, (%rbp,%rcx,4)
	addq	$32, %rcx
	addq	$-4, %rdx
	jne	 .L23
.L22:
	testq	%r10, %r10
	je	 .L24
	leaq	(%r12,%rcx,4), %rcx
	xorl	%edx, %edx
	nopl	(%rax)
.L25:
	movups	%xmm1, -16(%rcx,%rdx)
	movups	%xmm1, (%rcx,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %rsi
	jne	 .L25
.L24:
	movq	%r14, %rcx
	cmpq	%rax, %r14
	je	 .L26
	nop
.L20:
	movss	%xmm0, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rax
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