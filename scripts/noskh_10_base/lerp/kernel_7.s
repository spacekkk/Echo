lerp:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movss	, %xmm7 <lerp+0x18>
	subss	%xmm0, %xmm7
	xorl	%r14d, %r14d
	movl	%ecx, %r8d
	cmpl	$8, %ecx
	jb	 .L1
	leaq	-8(%r8), %r10
	movl	$7, %r9d
	cmpq	$24, %r10
	jae	 .L2
	xorl	%r14d, %r14d
.L7:
	leaq	(%rdi,%r14,4), %r10
	addq	$24, %r10
	leaq	24(%rdx,%r14,4), %r15
	leaq	24(%rsi,%r14,4), %rax
	leaq	(%rdi,%r9,4), %r11
	leaq	(%rdx,%r9,4), %r12
	leaq	(%rsi,%r9,4), %r9
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movss	-24(%r15,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	-24(%rax,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, -24(%r10,%rbx,4)
	movss	-20(%r15,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	-20(%rax,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, -20(%r10,%rbx,4)
	movss	-16(%r15,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	-16(%rax,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, -16(%r10,%rbx,4)
	movss	-12(%r15,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	-12(%rax,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, -12(%r10,%rbx,4)
	movss	-8(%r15,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	-8(%rax,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, -8(%r10,%rbx,4)
	movss	-4(%r15,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	-4(%rax,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, -4(%r10,%rbx,4)
	movss	(%r15,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rax,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%r10,%rbx,4)
	movss	(%r12,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%r9,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%r11,%rbx,4)
	leaq	(%r14,%rbx), %rbp
	addq	$15, %rbp
	addq	$8, %rbx
	cmpq	%r8, %rbp
	jb	 .L3
	addq	%rbx, %r14
.L1:
	cmpl	%ecx, %r14d
	jge	 .L0
	movl	%r14d, %r10d
	movq	%r8, %r9
	subq	%r10, %r9
	cmpq	$8, %r9
	jae	 .L4
.L9:
	movq	%r10, %rax
.L11:
	movl	%r8d, %ebp
	subl	%eax, %ebp
	movq	%rax, %rcx
	notq	%rcx
	testb	$1, %bpl
	je	 .L5
	movss	(%rdx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rax,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rax,4)
	addq	$1, %rax
.L5:
	addq	%r8, %rcx
	je	 .L0
	nopl	(%rax,%rax)
.L6:
	movss	(%rdx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rax,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rax,4)
	movss	4(%rdx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	4(%rsi,%rax,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 4(%rdi,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %r8
	jne	 .L6
	jmp	 .L0
.L2:
	movl	%r8d, %eax
	andl	$-8, %eax
	leaq	(%rdi,%rax,4), %r11
	leaq	(%rsi,%rax,4), %rbx
	cmpq	%rdi, %rbx
	seta	%bpl
	leaq	(%rdx,%rax,4), %rax
	cmpq	%rsi, %r11
	seta	%bl
	cmpq	%rdi, %rax
	seta	%al
	cmpq	%rdx, %r11
	seta	%r11b
	xorl	%r14d, %r14d
	testb	%bl, %bpl
	jne	 .L7
	andb	%r11b, %al
	jne	 .L7
	shrq	$3, %r10
	addq	$1, %r10
	movq	%r10, %r11
	andq	$-4, %r11
	leaq	(,%r11,8), %r14
	leaq	7(,%r11,8), %r9
	movaps	%xmm0, -48(%rsp)
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movaps	%xmm1, -16(%rsp)
	movaps	%xmm7, -64(%rsp)
	movaps	%xmm7, %xmm1
	shufps	$0, %xmm7, %xmm1
	movaps	%xmm1, -32(%rsp)
	leaq	124(%rdx), %r15
	leaq	124(%rsi), %rax
	xorl	%ebx, %ebx
	movq	%r11, %r12
nopw	%cs:(%rax,%rax)
.L8:
	movss	-28(%rax,%rbx), %xmm1
	movss	-60(%rax,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%rax,%rbx), %xmm1
	movss	-124(%rax,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	movaps	%xmm3, %xmm10
	movss	-120(%rax,%rbx), %xmm14
	movss	-116(%rax,%rbx), %xmm13
	movss	-112(%rax,%rbx), %xmm11
	movss	-28(%r15,%rbx), %xmm1
	movss	-60(%r15,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%r15,%rbx), %xmm1
	movss	-124(%r15,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movss	-120(%r15,%rbx), %xmm1
	movss	-116(%r15,%rbx), %xmm3
	movss	-112(%r15,%rbx), %xmm2
	movaps	-16(%rsp), %xmm6
	mulps	%xmm6, %xmm4
	movaps	-32(%rsp), %xmm8
	mulps	%xmm8, %xmm10
	addps	%xmm4, %xmm10
	movss	-24(%rax,%rbx), %xmm4
	movss	-56(%rax,%rbx), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	-88(%rax,%rbx), %xmm4
	unpcklps	%xmm4, %xmm14
	movlhps	%xmm5, %xmm14
	movss	-24(%r15,%rbx), %xmm4
	movss	-56(%r15,%rbx), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	-88(%r15,%rbx), %xmm4
	unpcklps	%xmm4, %xmm1
	movlhps	%xmm5, %xmm1
	mulps	%xmm6, %xmm1
	mulps	%xmm8, %xmm14
	addps	%xmm1, %xmm14
	movss	-20(%rax,%rbx), %xmm1
	movss	-52(%rax,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movss	-84(%rax,%rbx), %xmm1
	unpcklps	%xmm1, %xmm13
	movlhps	%xmm4, %xmm13
	movss	-20(%r15,%rbx), %xmm1
	movss	-52(%r15,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movss	-84(%r15,%rbx), %xmm1
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm4, %xmm3
	mulps	%xmm6, %xmm3
	mulps	%xmm8, %xmm13
	addps	%xmm3, %xmm13
	movss	-16(%rax,%rbx), %xmm1
	movss	-48(%rax,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movss	-80(%rax,%rbx), %xmm1
	unpcklps	%xmm1, %xmm11
	movlhps	%xmm3, %xmm11
	movss	-16(%r15,%rbx), %xmm1
	movss	-48(%r15,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movss	-80(%r15,%rbx), %xmm1
	unpcklps	%xmm1, %xmm2
	movlhps	%xmm3, %xmm2
	mulps	%xmm6, %xmm2
	mulps	%xmm8, %xmm11
	addps	%xmm2, %xmm11
	movss	-12(%rax,%rbx), %xmm1
	movss	-44(%rax,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%rax,%rbx), %xmm1
	movss	-108(%rax,%rbx), %xmm12
	unpcklps	%xmm1, %xmm12
	movlhps	%xmm2, %xmm12
	movss	-12(%r15,%rbx), %xmm1
	movss	-44(%r15,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%r15,%rbx), %xmm1
	movss	-108(%r15,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm6, %xmm3
	mulps	%xmm8, %xmm12
	addps	%xmm3, %xmm12
	movss	-8(%rax,%rbx), %xmm1
	movss	-40(%rax,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%rax,%rbx), %xmm1
	movss	-104(%rax,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	movss	-8(%r15,%rbx), %xmm1
	movss	-40(%r15,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%r15,%rbx), %xmm1
	movss	-104(%r15,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	mulps	%xmm6, %xmm4
	mulps	%xmm8, %xmm3
	addps	%xmm4, %xmm3
	movss	-4(%rax,%rbx), %xmm1
	movss	-36(%rax,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-68(%rax,%rbx), %xmm1
	movss	-100(%rax,%rbx), %xmm5
	unpcklps	%xmm1, %xmm5
	movlhps	%xmm2, %xmm5
	movss	-4(%r15,%rbx), %xmm1
	movss	-36(%r15,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-68(%r15,%rbx), %xmm1
	movss	-100(%r15,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	mulps	%xmm6, %xmm4
	mulps	%xmm8, %xmm5
	addps	%xmm4, %xmm5
	movss	(%rax,%rbx), %xmm1
	movss	-32(%rax,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-64(%rax,%rbx), %xmm1
	movss	-96(%rax,%rbx), %xmm7
	unpcklps	%xmm1, %xmm7
	movlhps	%xmm2, %xmm7
	movss	(%r15,%rbx), %xmm1
	movss	-32(%r15,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-64(%r15,%rbx), %xmm1
	movss	-96(%r15,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	mulps	%xmm6, %xmm4
	mulps	%xmm8, %xmm7
	addps	%xmm4, %xmm7
	movaps	%xmm11, %xmm2
	movlhps	%xmm13, %xmm2
	movaps	%xmm10, %xmm15
	unpcklps	%xmm14, %xmm15
	shufps	$36, %xmm2, %xmm15
	movaps	%xmm7, %xmm4
	movlhps	%xmm5, %xmm4
	movaps	%xmm12, %xmm2
	unpcklps	%xmm3, %xmm2
	shufps	$36, %xmm4, %xmm2
	movaps	%xmm13, %xmm1
	unpcklps	%xmm11, %xmm1
	movaps	%xmm14, %xmm4
	shufps	$17, %xmm10, %xmm4
	movaps	%xmm10, %xmm9
	shufps	$226, %xmm1, %xmm4
	movaps	%xmm5, %xmm1
	unpcklps	%xmm7, %xmm1
	movaps	%xmm3, %xmm8
	shufps	$17, %xmm12, %xmm8
	shufps	$226, %xmm1, %xmm8
	movaps	%xmm11, %xmm1
	unpckhpd	%xmm13, %xmm1
	unpckhps	%xmm14, %xmm10
	shufps	$36, %xmm1, %xmm10
	movaps	%xmm7, %xmm1
	unpckhpd	%xmm5, %xmm1
	movaps	%xmm12, %xmm6
	unpckhps	%xmm3, %xmm6
	shufps	$36, %xmm1, %xmm6
	unpckhps	%xmm11, %xmm13
	shufps	$51, %xmm9, %xmm14
	shufps	$226, %xmm13, %xmm14
	unpckhps	%xmm7, %xmm5
	shufps	$51, %xmm12, %xmm3
	shufps	$226, %xmm5, %xmm3
	movups	%xmm3, 112(%rdi,%rbx)
	movups	%xmm14, 96(%rdi,%rbx)
	movups	%xmm6, 80(%rdi,%rbx)
	movups	%xmm10, 64(%rdi,%rbx)
	movups	%xmm8, 48(%rdi,%rbx)
	movups	%xmm4, 32(%rdi,%rbx)
	movups	%xmm2, 16(%rdi,%rbx)
	movups	%xmm15, (%rdi,%rbx)
	subq	$-128, %rbx
	addq	$-4, %r12
	jne	 .L8
	cmpq	%r11, %r10
	movaps	-48(%rsp), %xmm0
	movaps	-64(%rsp), %xmm7
	jne	 .L7
	jmp	 .L1
.L4:
	leaq	(%rdi,%r10,4), %rax
	leaq	(%rdi,%r8,4), %rcx
	leaq	(%rsi,%r10,4), %r14
	leaq	(%rsi,%r8,4), %rbx
	leaq	(%rdx,%r10,4), %r11
	leaq	(%rdx,%r8,4), %rbp
	cmpq	%rbx, %rax
	setb	%r15b
	cmpq	%rcx, %r14
	setb	%bl
	cmpq	%rbp, %rax
	setb	%al
	cmpq	%rcx, %r11
	setb	%cl
	testb	%bl, %r15b
	jne	 .L9
	andb	%cl, %al
	jne	 .L9
	movq	%r9, %r11
	andq	$-8, %r11
	leaq	(%r11,%r10), %rax
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movaps	%xmm7, %xmm2
	shufps	$0, %xmm7, %xmm2
	leaq	(%rsi,%r10,4), %r14
	addq	$16, %r14
	leaq	(%rdx,%r10,4), %r15
	addq	$16, %r15
	leaq	(%rdi,%r10,4), %rbx
	addq	$16, %rbx
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L10:
	movups	-16(%r14,%rcx,4), %xmm3
	movups	(%r14,%rcx,4), %xmm4
	movups	-16(%r15,%rcx,4), %xmm5
	movups	(%r15,%rcx,4), %xmm6
	mulps	%xmm1, %xmm5
	mulps	%xmm1, %xmm6
	mulps	%xmm2, %xmm3
	addps	%xmm5, %xmm3
	mulps	%xmm2, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm3, -16(%rbx,%rcx,4)
	movups	%xmm4, (%rbx,%rcx,4)
	addq	$8, %rcx
	cmpq	%rcx, %r11
	jne	 .L10
	cmpq	%r11, %r9
	jne	 .L11
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq