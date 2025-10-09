lerp:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movss	, %xmm7 <lerp+0x16>
	subss	%xmm0, %xmm7
	movl	%ecx, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %r8d
	leaq	-1(%r8), %r9
	cmpq	$24, %r9
	jae	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L1:
	xorl	%eax, %eax
	jmp	 .L4
.L2:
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
	jne	 .L3
	andb	%r10b, %bl
	jne	 .L3
	shrq	$3, %r9
	addq	$1, %r9
	movq	%r9, %r10
	andq	$-4, %r10
	leaq	(,%r10,8), %rax
	movaps	%xmm0, -56(%rsp)
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movaps	%xmm1, -24(%rsp)
	movaps	%xmm7, -72(%rsp)
	movaps	%xmm7, %xmm1
	shufps	$0, %xmm7, %xmm1
	movaps	%xmm1, -40(%rsp)
	leaq	124(%rdx), %r11
	leaq	124(%rsi), %r14
	xorl	%ebx, %ebx
	movq	%r10, %r15
	nopl	(%rax)
.L5:
	movss	-28(%r14,%rbx), %xmm1
	movss	-60(%r14,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%r14,%rbx), %xmm1
	movss	-124(%r14,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	movaps	%xmm3, %xmm10
	movss	-120(%r14,%rbx), %xmm14
	movss	-116(%r14,%rbx), %xmm13
	movss	-112(%r14,%rbx), %xmm11
	movss	-28(%r11,%rbx), %xmm1
	movss	-60(%r11,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%r11,%rbx), %xmm1
	movss	-124(%r11,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movss	-120(%r11,%rbx), %xmm1
	movss	-116(%r11,%rbx), %xmm3
	movss	-112(%r11,%rbx), %xmm2
	movaps	-24(%rsp), %xmm6
	mulps	%xmm6, %xmm4
	movaps	-40(%rsp), %xmm8
	mulps	%xmm8, %xmm10
	addps	%xmm4, %xmm10
	movss	-24(%r14,%rbx), %xmm4
	movss	-56(%r14,%rbx), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	-88(%r14,%rbx), %xmm4
	unpcklps	%xmm4, %xmm14
	movlhps	%xmm5, %xmm14
	movss	-24(%r11,%rbx), %xmm4
	movss	-56(%r11,%rbx), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	-88(%r11,%rbx), %xmm4
	unpcklps	%xmm4, %xmm1
	movlhps	%xmm5, %xmm1
	mulps	%xmm6, %xmm1
	mulps	%xmm8, %xmm14
	addps	%xmm1, %xmm14
	movss	-20(%r14,%rbx), %xmm1
	movss	-52(%r14,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movss	-84(%r14,%rbx), %xmm1
	unpcklps	%xmm1, %xmm13
	movlhps	%xmm4, %xmm13
	movss	-20(%r11,%rbx), %xmm1
	movss	-52(%r11,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movss	-84(%r11,%rbx), %xmm1
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm4, %xmm3
	mulps	%xmm6, %xmm3
	mulps	%xmm8, %xmm13
	addps	%xmm3, %xmm13
	movss	-16(%r14,%rbx), %xmm1
	movss	-48(%r14,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movss	-80(%r14,%rbx), %xmm1
	unpcklps	%xmm1, %xmm11
	movlhps	%xmm3, %xmm11
	movss	-16(%r11,%rbx), %xmm1
	movss	-48(%r11,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movss	-80(%r11,%rbx), %xmm1
	unpcklps	%xmm1, %xmm2
	movlhps	%xmm3, %xmm2
	mulps	%xmm6, %xmm2
	mulps	%xmm8, %xmm11
	addps	%xmm2, %xmm11
	movss	-12(%r14,%rbx), %xmm1
	movss	-44(%r14,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%r14,%rbx), %xmm1
	movss	-108(%r14,%rbx), %xmm12
	unpcklps	%xmm1, %xmm12
	movlhps	%xmm2, %xmm12
	movss	-12(%r11,%rbx), %xmm1
	movss	-44(%r11,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%r11,%rbx), %xmm1
	movss	-108(%r11,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm6, %xmm3
	mulps	%xmm8, %xmm12
	addps	%xmm3, %xmm12
	movss	-8(%r14,%rbx), %xmm1
	movss	-40(%r14,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%r14,%rbx), %xmm1
	movss	-104(%r14,%rbx), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	movss	-8(%r11,%rbx), %xmm1
	movss	-40(%r11,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%r11,%rbx), %xmm1
	movss	-104(%r11,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	mulps	%xmm6, %xmm4
	mulps	%xmm8, %xmm3
	addps	%xmm4, %xmm3
	movss	-4(%r14,%rbx), %xmm1
	movss	-36(%r14,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-68(%r14,%rbx), %xmm1
	movss	-100(%r14,%rbx), %xmm5
	unpcklps	%xmm1, %xmm5
	movlhps	%xmm2, %xmm5
	movss	-4(%r11,%rbx), %xmm1
	movss	-36(%r11,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-68(%r11,%rbx), %xmm1
	movss	-100(%r11,%rbx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	mulps	%xmm6, %xmm4
	mulps	%xmm8, %xmm5
	addps	%xmm4, %xmm5
	movss	(%r14,%rbx), %xmm1
	movss	-32(%r14,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-64(%r14,%rbx), %xmm1
	movss	-96(%r14,%rbx), %xmm7
	unpcklps	%xmm1, %xmm7
	movlhps	%xmm2, %xmm7
	movss	(%r11,%rbx), %xmm1
	movss	-32(%r11,%rbx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-64(%r11,%rbx), %xmm1
	movss	-96(%r11,%rbx), %xmm4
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
	addq	$-4, %r15
	jne	 .L5
	cmpq	%r10, %r9
	movaps	-56(%rsp), %xmm0
	movaps	-72(%rsp), %xmm7
	je	 .L4
	nopw	(%rax,%rax)
.L3:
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
	movss	8(%rdx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	8(%rsi,%rax,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 8(%rdi,%rax,4)
	movss	12(%rdx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	12(%rsi,%rax,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 12(%rdi,%rax,4)
	movss	16(%rdx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	16(%rsi,%rax,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 16(%rdi,%rax,4)
	movss	20(%rdx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	20(%rsi,%rax,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 20(%rdi,%rax,4)
	movss	24(%rdx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	24(%rsi,%rax,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 24(%rdi,%rax,4)
	movss	28(%rdx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	28(%rsi,%rax,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 28(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%r8, %rax
	jb	 .L3
.L4:
	cmpl	%ecx, %eax
	jge	 .L0
	movl	%eax, %r9d
	movl	%ecx, %r10d
	movq	%r10, %r8
	subq	%r9, %r8
	cmpq	$8, %r8
	jae	 .L6
.L9:
	movq	%r9, %rcx
.L11:
	movl	%r10d, %ebp
	subl	%ecx, %ebp
	movq	%rcx, %rax
	notq	%rax
	testb	$1, %bpl
	je	 .L7
	movss	(%rdx,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rcx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rcx,4)
	addq	$1, %rcx
.L7:
	addq	%r10, %rax
	je	 .L0
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movss	(%rdx,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rcx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rcx,4)
	movss	4(%rdx,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	4(%rsi,%rcx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 4(%rdi,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r10
	jne	 .L8
	jmp	 .L0
.L6:
	leaq	(%rdi,%r9,4), %rax
	leaq	(%rdi,%r10,4), %rcx
	leaq	(%rsi,%r9,4), %r14
	leaq	(%rsi,%r10,4), %rbx
	leaq	(%rdx,%r9,4), %r11
	leaq	(%rdx,%r10,4), %rbp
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
	movq	%r8, %r11
	andq	$-8, %r11
	leaq	(%r11,%r9), %rcx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movaps	%xmm7, %xmm2
	shufps	$0, %xmm7, %xmm2
	leaq	(%rsi,%r9,4), %r14
	addq	$16, %r14
	leaq	(%rdx,%r9,4), %r15
	addq	$16, %r15
	leaq	(%rdi,%r9,4), %rax
	addq	$16, %rax
	xorl	%ebx, %ebx
	nopl	(%rax)
.L10:
	movups	-16(%r14,%rbx,4), %xmm3
	movups	(%r14,%rbx,4), %xmm4
	movups	-16(%r15,%rbx,4), %xmm5
	movups	(%r15,%rbx,4), %xmm6
	mulps	%xmm1, %xmm5
	mulps	%xmm1, %xmm6
	mulps	%xmm2, %xmm3
	addps	%xmm5, %xmm3
	mulps	%xmm2, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm3, -16(%rax,%rbx,4)
	movups	%xmm4, (%rax,%rbx,4)
	addq	$8, %rbx
	cmpq	%rbx, %r11
	jne	 .L10
	cmpq	%r11, %r8
	jne	 .L11
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq