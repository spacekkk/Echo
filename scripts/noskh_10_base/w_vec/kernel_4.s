w_vec:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jb	 .L1
	movl	%ecx, %eax
	andl	$-8, %eax
	je	 .L2
	movl	%eax, %r8d
	leaq	-1(%r8), %r9
	cmpq	$24, %r9
	jae	 .L3
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L4:
	movss	(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rdx,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	movss	4(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rdx,%rax,4), %xmm1
	movss	%xmm1, 4(%rdi,%rax,4)
	movss	8(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	8(%rdx,%rax,4), %xmm1
	movss	%xmm1, 8(%rdi,%rax,4)
	movss	12(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	12(%rdx,%rax,4), %xmm1
	movss	%xmm1, 12(%rdi,%rax,4)
	movss	16(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	16(%rdx,%rax,4), %xmm1
	movss	%xmm1, 16(%rdi,%rax,4)
	movss	20(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	20(%rdx,%rax,4), %xmm1
	movss	%xmm1, 20(%rdi,%rax,4)
	movss	24(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	24(%rdx,%rax,4), %xmm1
	movss	%xmm1, 24(%rdi,%rax,4)
	movss	28(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	28(%rdx,%rax,4), %xmm1
	movss	%xmm1, 28(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%r8, %rax
	jb	 .L4
.L11:
	cmpl	%ecx, %eax
	jl	 .L5
	jmp	 .L0
.L1:
	movss	(%rsi), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rdx), %xmm1
	movss	%xmm1, (%rdi)
	cmpl	$1, %ecx
	je	 .L0
	movss	4(%rsi), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rdx), %xmm1
	movss	%xmm1, 4(%rdi)
	cmpl	$2, %ecx
	je	 .L0
	movss	8(%rsi), %xmm1
	mulss	%xmm0, %xmm1
	addss	8(%rdx), %xmm1
	movss	%xmm1, 8(%rdi)
	cmpl	$3, %ecx
	je	 .L0
	movss	12(%rsi), %xmm1
	mulss	%xmm0, %xmm1
	addss	12(%rdx), %xmm1
	movss	%xmm1, 12(%rdi)
	cmpl	$4, %ecx
	je	 .L0
	movss	16(%rsi), %xmm1
	mulss	%xmm0, %xmm1
	addss	16(%rdx), %xmm1
	movss	%xmm1, 16(%rdi)
	cmpl	$5, %ecx
	je	 .L0
	movss	20(%rsi), %xmm1
	mulss	%xmm0, %xmm1
	addss	20(%rdx), %xmm1
	movss	%xmm1, 20(%rdi)
	cmpl	$6, %ecx
	je	 .L0
	mulss	24(%rsi), %xmm0
	addss	24(%rdx), %xmm0
	movss	%xmm0, 24(%rdi)
	jmp	 .L0
.L2:
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	jge	 .L0
.L5:
	movl	%eax, %eax
	movl	%ecx, %r11d
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L6
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rdi,%r11,4), %rbp
	leaq	(%rsi,%rax,4), %r8
	leaq	(%rsi,%r11,4), %rbx
	leaq	(%rdx,%rax,4), %r10
	leaq	(%rdx,%r11,4), %r14
	cmpq	%rbx, %rcx
	setb	%r15b
	cmpq	%rbp, %r8
	setb	%bl
	cmpq	%r14, %rcx
	setb	%cl
	cmpq	%rbp, %r10
	setb	%r8b
	testb	%bl, %r15b
	jne	 .L6
	andb	%r8b, %cl
	jne	 .L6
	movq	%r9, %r8
	andq	$-8, %r8
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L7
	movabsq	$4611686018427387900, %rcx
	orq	$2, %rcx
	andq	%r10, %rcx
	leaq	(%rdi,%rax,4), %r14
	addq	$48, %r14
	leaq	(%rdx,%rax,4), %r15
	addq	$48, %r15
	leaq	(%rsi,%rax,4), %r12
	addq	$48, %r12
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movups	-48(%r12,%rbx,4), %xmm2
	movups	-32(%r12,%rbx,4), %xmm3
	movups	-48(%r15,%rbx,4), %xmm4
	movups	-32(%r15,%rbx,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, -48(%r14,%rbx,4)
	movups	%xmm3, -32(%r14,%rbx,4)
	movups	-16(%r12,%rbx,4), %xmm2
	movups	(%r12,%rbx,4), %xmm3
	movups	-16(%r15,%rbx,4), %xmm4
	movups	(%r15,%rbx,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, -16(%r14,%rbx,4)
	movups	%xmm3, (%r14,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rcx
	jne	 .L8
	jmp	 .L9
.L3:
	leaq	(%rdi,%r8,4), %rax
	leaq	(%rsi,%r8,4), %rbx
	cmpq	%rdi, %rbx
	seta	%r11b
	leaq	(%rdx,%r8,4), %rbx
	cmpq	%rsi, %rax
	seta	%bpl
	cmpq	%rdi, %rbx
	seta	%bl
	cmpq	%rdx, %rax
	seta	%r10b
	xorl	%eax, %eax
	testb	%bpl, %r11b
	jne	 .L4
	andb	%r10b, %bl
	jne	 .L4
	shrq	$3, %r9
	addq	$1, %r9
	movq	%r9, %r10
	andq	$-4, %r10
	leaq	(,%r10,8), %rax
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movaps	%xmm1, -16(%rsp)
	leaq	124(%rdx), %r11
	leaq	124(%rsi), %r14
	xorl	%ebx, %ebx
	movq	%r10, %r15
	nopw	(%rax,%rax)
.L10:
	movss	-28(%r14,%rbx), %xmm1
	movss	-60(%r14,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%r14,%rbx), %xmm1
	movss	-124(%r14,%rbx), %xmm9
	unpcklps	%xmm1, %xmm9
	movlhps	%xmm2, %xmm9
	movss	-120(%r14,%rbx), %xmm12
	movss	-116(%r14,%rbx), %xmm11
	movss	-112(%r14,%rbx), %xmm10
	movss	-28(%r11,%rbx), %xmm1
	movss	-60(%r11,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%r11,%rbx), %xmm1
	movss	-124(%r11,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movss	-120(%r11,%rbx), %xmm2
	movss	-116(%r11,%rbx), %xmm3
	movss	-112(%r11,%rbx), %xmm1
	movaps	-16(%rsp), %xmm13
	mulps	%xmm13, %xmm9
	addps	%xmm4, %xmm9
	movss	-24(%r14,%rbx), %xmm4
	movss	-56(%r14,%rbx), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	-88(%r14,%rbx), %xmm4
	unpcklps	%xmm4, %xmm12
	movlhps	%xmm5, %xmm12
	movss	-24(%r11,%rbx), %xmm4
	movss	-56(%r11,%rbx), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	-88(%r11,%rbx), %xmm4
	unpcklps	%xmm4, %xmm2
	movlhps	%xmm5, %xmm2
	mulps	%xmm13, %xmm12
	addps	%xmm2, %xmm12
	movss	-20(%r14,%rbx), %xmm2
	movss	-52(%r14,%rbx), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	-84(%r14,%rbx), %xmm2
	unpcklps	%xmm2, %xmm11
	movlhps	%xmm4, %xmm11
	movss	-20(%r11,%rbx), %xmm2
	movss	-52(%r11,%rbx), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	-84(%r11,%rbx), %xmm2
	unpcklps	%xmm2, %xmm3
	movlhps	%xmm4, %xmm3
	mulps	%xmm13, %xmm11
	addps	%xmm3, %xmm11
	movss	-16(%r14,%rbx), %xmm2
	movss	-48(%r14,%rbx), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-80(%r14,%rbx), %xmm2
	unpcklps	%xmm2, %xmm10
	movlhps	%xmm3, %xmm10
	movss	-16(%r11,%rbx), %xmm2
	movss	-48(%r11,%rbx), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-80(%r11,%rbx), %xmm2
	unpcklps	%xmm2, %xmm1
	movlhps	%xmm3, %xmm1
	mulps	%xmm13, %xmm10
	addps	%xmm1, %xmm10
	movss	-12(%r14,%rbx), %xmm1
	movss	-44(%r14,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%r14,%rbx), %xmm1
	movss	-108(%r14,%rbx), %xmm8
	unpcklps	%xmm1, %xmm8
	movlhps	%xmm2, %xmm8
	movss	-12(%r11,%rbx), %xmm1
	movss	-44(%r11,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%r11,%rbx), %xmm1
	movss	-108(%r11,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm13, %xmm8
	addps	%xmm3, %xmm8
	movss	-8(%r14,%rbx), %xmm1
	movss	-40(%r14,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%r14,%rbx), %xmm1
	movss	-104(%r14,%rbx), %xmm7
	unpcklps	%xmm1, %xmm7
	movlhps	%xmm2, %xmm7
	movss	-8(%r11,%rbx), %xmm1
	movss	-40(%r11,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%r11,%rbx), %xmm1
	movss	-104(%r11,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm13, %xmm7
	addps	%xmm3, %xmm7
	movss	-4(%r14,%rbx), %xmm1
	movss	-36(%r14,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-68(%r14,%rbx), %xmm3
	movss	-100(%r14,%rbx), %xmm1
	unpcklps	%xmm3, %xmm1
	movlhps	%xmm2, %xmm1
	movss	-4(%r11,%rbx), %xmm2
	movss	-36(%r11,%rbx), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-68(%r11,%rbx), %xmm2
	movss	-100(%r11,%rbx), %xmm5
	unpcklps	%xmm2, %xmm5
	movlhps	%xmm3, %xmm5
	mulps	%xmm13, %xmm1
	addps	%xmm5, %xmm1
	movss	(%r14,%rbx), %xmm2
	movss	-32(%r14,%rbx), %xmm5
	unpcklps	%xmm2, %xmm5
	movss	-64(%r14,%rbx), %xmm2
	movss	-96(%r14,%rbx), %xmm3
	unpcklps	%xmm2, %xmm3
	movlhps	%xmm5, %xmm3
	movss	(%r11,%rbx), %xmm2
	movss	-32(%r11,%rbx), %xmm5
	unpcklps	%xmm2, %xmm5
	movss	-64(%r11,%rbx), %xmm2
	movss	-96(%r11,%rbx), %xmm6
	unpcklps	%xmm2, %xmm6
	movlhps	%xmm5, %xmm6
	mulps	%xmm13, %xmm3
	addps	%xmm6, %xmm3
	movaps	%xmm10, %xmm2
	movlhps	%xmm11, %xmm2
	movaps	%xmm9, %xmm13
	unpcklps	%xmm12, %xmm13
	shufps	$36, %xmm2, %xmm13
	movaps	%xmm3, %xmm2
	movlhps	%xmm1, %xmm2
	movaps	%xmm8, %xmm15
	unpcklps	%xmm7, %xmm15
	shufps	$36, %xmm2, %xmm15
	movaps	%xmm11, %xmm5
	unpcklps	%xmm10, %xmm5
	movaps	%xmm12, %xmm2
	shufps	$17, %xmm9, %xmm2
	shufps	$226, %xmm5, %xmm2
	movaps	%xmm1, %xmm5
	unpcklps	%xmm3, %xmm5
	movaps	%xmm7, %xmm4
	shufps	$17, %xmm8, %xmm4
	shufps	$226, %xmm5, %xmm4
	movaps	%xmm10, %xmm5
	unpckhpd	%xmm11, %xmm5
	movaps	%xmm9, %xmm6
	unpckhps	%xmm12, %xmm6
	shufps	$36, %xmm5, %xmm6
	movaps	%xmm3, %xmm5
	unpckhpd	%xmm1, %xmm5
	movaps	%xmm8, %xmm14
	unpckhps	%xmm7, %xmm14
	shufps	$36, %xmm5, %xmm14
	unpckhps	%xmm10, %xmm11
	shufps	$51, %xmm9, %xmm12
	shufps	$226, %xmm11, %xmm12
	unpckhps	%xmm3, %xmm1
	shufps	$51, %xmm8, %xmm7
	shufps	$226, %xmm1, %xmm7
	movups	%xmm7, 112(%rdi,%rbx)
	movups	%xmm12, 96(%rdi,%rbx)
	movups	%xmm14, 80(%rdi,%rbx)
	movups	%xmm6, 64(%rdi,%rbx)
	movups	%xmm4, 48(%rdi,%rbx)
	movups	%xmm2, 32(%rdi,%rbx)
	movups	%xmm15, 16(%rdi,%rbx)
	movups	%xmm13, (%rdi,%rbx)
	subq	$-128, %rbx
	addq	$-4, %r15
	jne	 .L10
	cmpq	%r10, %r9
	jne	 .L4
	jmp	 .L11
.L7:
	xorl	%ebx, %ebx
.L9:
	testb	$1, %r10b
	je	 .L12
	addq	%rax, %rbx
	movups	(%rsi,%rbx,4), %xmm2
	movups	16(%rsi,%rbx,4), %xmm3
	movups	(%rdx,%rbx,4), %xmm4
	movups	16(%rdx,%rbx,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%rdi,%rbx,4)
	movups	%xmm3, 16(%rdi,%rbx,4)
.L12:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L6:
	movl	%r11d, %ebp
	subl	%eax, %ebp
	movq	%rax, %rcx
	notq	%rcx
	testb	$1, %bpl
	je	 .L13
	movss	(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rdx,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	addq	$1, %rax
.L13:
	addq	%r11, %rcx
	je	 .L0
	nopl	(%rax,%rax)
.L14:
	movss	(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rdx,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	movss	4(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rdx,%rax,4), %xmm1
	movss	%xmm1, 4(%rdi,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %r11
	jne	 .L14
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq