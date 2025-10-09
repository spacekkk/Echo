gemv:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-4, %eax
	je	 .L1
	movl	%eax, %ebx
	movl	%esi, %r9d
	movl	%edi, %r11d
	cmpl	%esi, %eax
	jae	 .L2
	movq	%rbx, %r10
	notq	%r10
	addq	%r9, %r10
	movl	%r9d, %r14d
	andl	$3, %r14d
	leaq	12(%rdx), %rdi
	leaq	(,%r9,4), %r15
	xorl	%r12d, %r12d
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movss	%xmm0, (%r8,%r12,4)
	addq	$1, %r12
	addq	%r15, %rdi
	addq	%r15, %rdx
	cmpq	%r11, %r12
	je	 .L0
.L3:
	xorps	%xmm0, %xmm0
	xorl	%eax, %eax
	nop
.L4:
	movss	-12(%rdi,%rax,4), %xmm1
	movss	-8(%rdi,%rax,4), %xmm2
	mulss	(%rcx,%rax,4), %xmm1
	mulss	4(%rcx,%rax,4), %xmm2
	addss	%xmm0, %xmm1
	movss	-4(%rdi,%rax,4), %xmm3
	mulss	8(%rcx,%rax,4), %xmm3
	addss	%xmm1, %xmm2
	movss	(%rdi,%rax,4), %xmm0
	mulss	12(%rcx,%rax,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rax
	cmpq	%rbx, %rax
	jb	 .L4
	testq	%r14, %r14
	je	 .L5
	movq	%r14, %rsi
	movq	%rbx, %rax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movss	(%rdx,%rax,4), %xmm1
	mulss	(%rcx,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rax
	addq	$-1, %rsi
	jne	 .L6
	cmpq	$3, %r10
	jae	 .L7
	jmp	 .L8
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movq	%rbx, %rax
	cmpq	$3, %r10
	jb	 .L8
	nopl	(%rax)
.L7:
	movss	(%rdx,%rax,4), %xmm1
	movss	4(%rdx,%rax,4), %xmm2
	mulss	(%rcx,%rax,4), %xmm1
	mulss	4(%rcx,%rax,4), %xmm2
	addss	%xmm0, %xmm1
	movss	8(%rdx,%rax,4), %xmm3
	mulss	8(%rcx,%rax,4), %xmm3
	addss	%xmm1, %xmm2
	movss	12(%rdx,%rax,4), %xmm0
	mulss	12(%rcx,%rax,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rax
	cmpq	%rax, %r9
	jne	 .L7
	jmp	 .L8
.L1:
	cmpl	%esi, %eax
	jae	 .L9
	movl	%eax, %r10d
	movl	%esi, %esi
	movl	%edi, %r9d
	movq	%r10, %r14
	notq	%r14
	addq	%rsi, %r14
	movl	%esi, %r15d
	andl	$3, %r15d
	leaq	(,%rsi,4), %r11
	xorl	%ebx, %ebx
	jmp	 .L10
	nopl	(%rax,%rax)
.L14:
	movss	%xmm0, (%r8,%rbx,4)
	addq	$1, %rbx
	addq	%r11, %rdx
	cmpq	%r9, %rbx
	je	 .L0
.L10:
	xorps	%xmm0, %xmm0
	testq	%r15, %r15
	je	 .L11
	movq	%r15, %rdi
	movq	%r10, %rax
nopw	%cs:(%rax,%rax)
	nop
.L12:
	movss	(%rdx,%rax,4), %xmm1
	mulss	(%rcx,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rax
	addq	$-1, %rdi
	jne	 .L12
	cmpq	$3, %r14
	jae	 .L13
	jmp	 .L14
.L11:
	movq	%r10, %rax
	cmpq	$3, %r14
	jb	 .L14
	nopl	(%rax)
.L13:
	movss	(%rdx,%rax,4), %xmm1
	movss	4(%rdx,%rax,4), %xmm2
	mulss	(%rcx,%rax,4), %xmm1
	mulss	4(%rcx,%rax,4), %xmm2
	addss	%xmm0, %xmm1
	movss	8(%rdx,%rax,4), %xmm3
	mulss	8(%rcx,%rax,4), %xmm3
	addss	%xmm1, %xmm2
	movss	12(%rdx,%rax,4), %xmm0
	mulss	12(%rcx,%rax,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rax
	cmpq	%rax, %rsi
	jne	 .L13
	jmp	 .L14
.L2:
	addq	$12, %rdx
	shlq	$2, %r9
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L16:
	xorps	%xmm0, %xmm0
	xorl	%esi, %esi
nopw	%cs:(%rax,%rax)
	nop
.L15:
	movss	-12(%rdx,%rsi,4), %xmm1
	movss	-8(%rdx,%rsi,4), %xmm2
	mulss	(%rcx,%rsi,4), %xmm1
	mulss	4(%rcx,%rsi,4), %xmm2
	addss	%xmm0, %xmm1
	movss	-4(%rdx,%rsi,4), %xmm3
	mulss	8(%rcx,%rsi,4), %xmm3
	addss	%xmm1, %xmm2
	movss	(%rdx,%rsi,4), %xmm0
	mulss	12(%rcx,%rsi,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rsi
	cmpq	%rbx, %rsi
	jb	 .L15
	movss	%xmm0, (%r8,%rax,4)
	addq	$1, %rax
	addq	%r9, %rdx
	cmpq	%r11, %rax
	jne	 .L16
	jmp	 .L0
.L9:
	movl	%edi, %edx
	shlq	$2, %rdx
	movq	%r8, %rdi
	xorl	%esi, %esi
	callq	 .L0
.L0:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq