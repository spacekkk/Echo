w_vec:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testq	%rcx, %rcx
	je	 .L0
	movq	%rdx, %r8
	movq	%rcx, %r10
	andq	$-8, %r10
	je	 .L1
	leaq	-1(%r10), %r9
	cmpq	$24, %r9
	jae	 .L2
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L3:
	movss	(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi,%rdx,4), %xmm1
	movss	%xmm1, (%r8,%rdx,4)
	movss	4(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rsi,%rdx,4), %xmm1
	movss	%xmm1, 4(%r8,%rdx,4)
	movss	8(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	8(%rsi,%rdx,4), %xmm1
	movss	%xmm1, 8(%r8,%rdx,4)
	movss	12(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	12(%rsi,%rdx,4), %xmm1
	movss	%xmm1, 12(%r8,%rdx,4)
	movss	16(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	16(%rsi,%rdx,4), %xmm1
	movss	%xmm1, 16(%r8,%rdx,4)
	movss	20(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	20(%rsi,%rdx,4), %xmm1
	movss	%xmm1, 20(%r8,%rdx,4)
	movss	24(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	24(%rsi,%rdx,4), %xmm1
	movss	%xmm1, 24(%r8,%rdx,4)
	movss	28(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	28(%rsi,%rdx,4), %xmm1
	movss	%xmm1, 28(%r8,%rdx,4)
	addq	$8, %rdx
	cmpq	%r10, %rdx
	jb	 .L3
.L9:
	cmpq	%rcx, %rdx
	jb	 .L4
	jmp	 .L0
.L1:
	xorl	%edx, %edx
	cmpq	%rcx, %rdx
	jae	 .L0
.L4:
	movq	%rcx, %r11
	subq	%rdx, %r11
	cmpq	$8, %r11
	jae	 .L5
.L10:
	movl	%ecx, %ebp
	subl	%edx, %ebp
	movq	%rdx, %rax
	notq	%rax
	testb	$1, %bpl
	je	 .L6
	movss	(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi,%rdx,4), %xmm1
	movss	%xmm1, (%r8,%rdx,4)
	addq	$1, %rdx
.L6:
	addq	%rcx, %rax
	je	 .L0
	nopl	(%rax,%rax)
.L7:
	movss	(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi,%rdx,4), %xmm1
	movss	%xmm1, (%r8,%rdx,4)
	movss	4(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rsi,%rdx,4), %xmm1
	movss	%xmm1, 4(%r8,%rdx,4)
	addq	$2, %rdx
	cmpq	%rdx, %rcx
	jne	 .L7
	jmp	 .L0
.L2:
	shrq	$3, %r9
	leaq	24(%r8), %r11
	movl	$32, %edx
	movq	%r9, %rax
	mulq	%rdx
	seto	%bpl
	leaq	(%r8,%rax), %r14
	addq	$24, %r14
	xorl	%edx, %edx
	cmpq	%r11, %r14
	jb	 .L3
	testb	%bpl, %bpl
	jne	 .L3
	leaq	28(%r8), %r11
	leaq	(%r8,%rax), %rbx
	addq	$28, %rbx
	cmpq	%r11, %rbx
	jb	 .L3
	testb	%bpl, %bpl
	jne	 .L3
	leaq	20(%r8), %r11
	leaq	(%r8,%rax), %rbx
	addq	$20, %rbx
	cmpq	%r11, %rbx
	jb	 .L3
	testb	%bpl, %bpl
	jne	 .L3
	leaq	16(%r8), %r11
	leaq	(%r8,%rax), %rbx
	addq	$16, %rbx
	cmpq	%r11, %rbx
	jb	 .L3
	testb	%bpl, %bpl
	jne	 .L3
	leaq	12(%r8), %r11
	leaq	(%r8,%rax), %rbx
	addq	$12, %rbx
	cmpq	%r11, %rbx
	jb	 .L3
	testb	%bpl, %bpl
	jne	 .L3
	leaq	8(%r8), %r11
	leaq	(%r8,%rax), %rbx
	addq	$8, %rbx
	cmpq	%r11, %rbx
	jb	 .L3
	testb	%bpl, %bpl
	jne	 .L3
	leaq	4(%r8), %r11
	leaq	(%r8,%rax), %rbx
	addq	$4, %rbx
	cmpq	%r11, %rbx
	jb	 .L3
	testb	%bpl, %bpl
	jne	 .L3
	addq	%r8, %rax
	cmpq	%r8, %rax
	jb	 .L3
	testb	%bpl, %bpl
	jne	 .L3
	leaq	(,%rcx,4), %rax
	andq	$-32, %rax
	leaq	(%r8,%rax), %rdx
	leaq	(%rdi,%rax), %rbp
	addq	%rsi, %rax
	cmpq	%r8, %rbp
	seta	%bpl
	cmpq	%rdi, %rdx
	seta	%bl
	cmpq	%r8, %rax
	seta	%al
	cmpq	%rsi, %rdx
	seta	%r11b
	xorl	%edx, %edx
	testb	%bl, %bpl
	jne	 .L3
	andb	%r11b, %al
	jne	 .L3
	addq	$1, %r9
	movq	%r9, %r11
	andq	$-4, %r11
	leaq	(,%r11,8), %rdx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movaps	%xmm1, -16(%rsp)
	leaq	124(%rsi), %r14
	leaq	124(%rdi), %rbx
	xorl	%eax, %eax
	movq	%r11, %r15
nopw	%cs:(%rax,%rax)
.L8:
	movss	-28(%rbx,%rax), %xmm1
	movss	-60(%rbx,%rax), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%rbx,%rax), %xmm1
	movss	-124(%rbx,%rax), %xmm9
	unpcklps	%xmm1, %xmm9
	movlhps	%xmm2, %xmm9
	movss	-120(%rbx,%rax), %xmm12
	movss	-116(%rbx,%rax), %xmm11
	movss	-112(%rbx,%rax), %xmm10
	movss	-28(%r14,%rax), %xmm1
	movss	-60(%r14,%rax), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%r14,%rax), %xmm1
	movss	-124(%r14,%rax), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movss	-120(%r14,%rax), %xmm2
	movss	-116(%r14,%rax), %xmm3
	movss	-112(%r14,%rax), %xmm1
	movaps	-16(%rsp), %xmm13
	mulps	%xmm13, %xmm9
	addps	%xmm4, %xmm9
	movss	-24(%rbx,%rax), %xmm4
	movss	-56(%rbx,%rax), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	-88(%rbx,%rax), %xmm4
	unpcklps	%xmm4, %xmm12
	movlhps	%xmm5, %xmm12
	movss	-24(%r14,%rax), %xmm4
	movss	-56(%r14,%rax), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	-88(%r14,%rax), %xmm4
	unpcklps	%xmm4, %xmm2
	movlhps	%xmm5, %xmm2
	mulps	%xmm13, %xmm12
	addps	%xmm2, %xmm12
	movss	-20(%rbx,%rax), %xmm2
	movss	-52(%rbx,%rax), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	-84(%rbx,%rax), %xmm2
	unpcklps	%xmm2, %xmm11
	movlhps	%xmm4, %xmm11
	movss	-20(%r14,%rax), %xmm2
	movss	-52(%r14,%rax), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	-84(%r14,%rax), %xmm2
	unpcklps	%xmm2, %xmm3
	movlhps	%xmm4, %xmm3
	mulps	%xmm13, %xmm11
	addps	%xmm3, %xmm11
	movss	-16(%rbx,%rax), %xmm2
	movss	-48(%rbx,%rax), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-80(%rbx,%rax), %xmm2
	unpcklps	%xmm2, %xmm10
	movlhps	%xmm3, %xmm10
	movss	-16(%r14,%rax), %xmm2
	movss	-48(%r14,%rax), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-80(%r14,%rax), %xmm2
	unpcklps	%xmm2, %xmm1
	movlhps	%xmm3, %xmm1
	mulps	%xmm13, %xmm10
	addps	%xmm1, %xmm10
	movss	-12(%rbx,%rax), %xmm1
	movss	-44(%rbx,%rax), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%rbx,%rax), %xmm1
	movss	-108(%rbx,%rax), %xmm8
	unpcklps	%xmm1, %xmm8
	movlhps	%xmm2, %xmm8
	movss	-12(%r14,%rax), %xmm1
	movss	-44(%r14,%rax), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%r14,%rax), %xmm1
	movss	-108(%r14,%rax), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm13, %xmm8
	addps	%xmm3, %xmm8
	movss	-8(%rbx,%rax), %xmm1
	movss	-40(%rbx,%rax), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%rbx,%rax), %xmm1
	movss	-104(%rbx,%rax), %xmm7
	unpcklps	%xmm1, %xmm7
	movlhps	%xmm2, %xmm7
	movss	-8(%r14,%rax), %xmm1
	movss	-40(%r14,%rax), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%r14,%rax), %xmm1
	movss	-104(%r14,%rax), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm13, %xmm7
	addps	%xmm3, %xmm7
	movss	-4(%rbx,%rax), %xmm1
	movss	-36(%rbx,%rax), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-68(%rbx,%rax), %xmm3
	movss	-100(%rbx,%rax), %xmm1
	unpcklps	%xmm3, %xmm1
	movlhps	%xmm2, %xmm1
	movss	-4(%r14,%rax), %xmm2
	movss	-36(%r14,%rax), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-68(%r14,%rax), %xmm2
	movss	-100(%r14,%rax), %xmm5
	unpcklps	%xmm2, %xmm5
	movlhps	%xmm3, %xmm5
	mulps	%xmm13, %xmm1
	addps	%xmm5, %xmm1
	movss	(%rbx,%rax), %xmm2
	movss	-32(%rbx,%rax), %xmm5
	unpcklps	%xmm2, %xmm5
	movss	-64(%rbx,%rax), %xmm2
	movss	-96(%rbx,%rax), %xmm3
	unpcklps	%xmm2, %xmm3
	movlhps	%xmm5, %xmm3
	movss	(%r14,%rax), %xmm2
	movss	-32(%r14,%rax), %xmm5
	unpcklps	%xmm2, %xmm5
	movss	-64(%r14,%rax), %xmm2
	movss	-96(%r14,%rax), %xmm6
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
	movups	%xmm7, 112(%r8,%rax)
	movups	%xmm12, 96(%r8,%rax)
	movups	%xmm14, 80(%r8,%rax)
	movups	%xmm6, 64(%r8,%rax)
	movups	%xmm4, 48(%r8,%rax)
	movups	%xmm2, 32(%r8,%rax)
	movups	%xmm15, 16(%r8,%rax)
	movups	%xmm13, (%r8,%rax)
	subq	$-128, %rax
	addq	$-4, %r15
	jne	 .L8
	cmpq	%r11, %r9
	jne	 .L3
	jmp	 .L9
.L5:
	leaq	(%r8,%rdx,4), %rax
	leaq	(%r8,%rcx,4), %rbp
	leaq	(%rdi,%rdx,4), %r9
	leaq	(%rdi,%rcx,4), %rbx
	leaq	(%rsi,%rdx,4), %r10
	leaq	(%rsi,%rcx,4), %r14
	cmpq	%rbx, %rax
	setb	%r15b
	cmpq	%rbp, %r9
	setb	%bl
	cmpq	%r14, %rax
	setb	%al
	cmpq	%rbp, %r10
	setb	%r9b
	testb	%bl, %r15b
	jne	 .L10
	andb	%r9b, %al
	jne	 .L10
	movq	%r11, %r9
	andq	$-8, %r9
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-8(%r9), %rax
	movq	%rax, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rax, %rax
	je	 .L11
	movabsq	$4611686018427387900, %rax
	orq	$2, %rax
	andq	%r10, %rax
	leaq	(%r8,%rdx,4), %r14
	addq	$48, %r14
	leaq	(%rsi,%rdx,4), %r15
	addq	$48, %r15
	leaq	(%rdi,%rdx,4), %r12
	addq	$48, %r12
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L12:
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
	addq	$-2, %rax
	jne	 .L12
	testb	$1, %r10b
	je	 .L13
.L15:
	addq	%rdx, %rbx
	movups	(%rdi,%rbx,4), %xmm2
	movups	16(%rdi,%rbx,4), %xmm3
	movups	(%rsi,%rbx,4), %xmm4
	movups	16(%rsi,%rbx,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%r8,%rbx,4)
	movups	%xmm3, 16(%r8,%rbx,4)
.L13:
	cmpq	%r9, %r11
	jne	 .L14
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L14:
	addq	%r9, %rdx
	jmp	 .L10
.L11:
	xorl	%ebx, %ebx
	testb	$1, %r10b
	jne	 .L15
	jmp	 .L13