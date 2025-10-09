ger:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$40, %rsp
	movq	%r8, -56(%rsp)
	movq	%rdx, -112(%rsp)
	movl	%edi, -116(%rsp)
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	movl	-116(%rsp), %eax
	movl	%eax, %r12d
	movl	%eax, %edx
	andl	$-8, %r12d
	movq	%rdx, -72(%rsp)
	je	 .L1
	movl	%r12d, %edi
	movl	%esi, %esi
	movq	%rsi, -80(%rsp)
	movslq	%eax, %r9
	leaq	(%rcx,%rdi,4), %r13
	leaq	(%rcx,%r9,4), %rax
	movq	%rax, 24(%rsp)
	movq	%r9, %rax
	subq	%rdi, %rax
	leaq	-1(%rdi), %rsi
	movq	%rsi, -88(%rsp)
	shrq	$3, %rsi
	addq	$1, %rsi
	leaq	-8(%rax), %rbp
	movq	%rbp, (%rsp)
	shrq	$3, %rbp
	addq	$1, %rbp
	movabsq	$4611686018427387902, %rbx
	addq	$-2, %rbx
	movq	%rsi, 16(%rsp)
	andq	%rsi, %rbx
	movq	%rbx, -64(%rsp)
	leaq	(,%rbx,8), %rsi
	movq	%rsi, 8(%rsp)
	movq	%rax, -104(%rsp)
	movq	%rax, %rsi
	andq	$-8, %rsi
	movq	%rbp, %rax
	movq	%rbp, -8(%rsp)
	andq	$-2, %rbp
	movq	%rbp, -32(%rsp)
	movq	%r9, %rax
	negq	%rax
	movq	%rax, 32(%rsp)
	movq	%rsi, -16(%rsp)
	leaq	(%rsi,%rdi), %rax
	movq	%rax, -24(%rsp)
	leaq	(,%rdx,4), %rax
	movq	%rax, -96(%rsp)
	leaq	124(%rcx), %rbp
	movq	-112(%rsp), %rdx
	leaq	(%rdx,%rdi,4), %r14
	addq	$48, %r14
	xorl	%r15d, %r15d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
.L6:
	movq	-96(%rsp), %rax
	addq	%rax, %rdx
	addq	$1, %r15
	addq	%rax, %r14
	cmpq	-80(%rsp), %r15
	je	 .L0
.L2:
	movq	%r15, %r11
	imulq	-72(%rsp), %r11
	leaq	(%r11,%rdi), %rax
	movq	-112(%rsp), %rsi
	leaq	(%rsi,%rax,4), %r8
	movq	-56(%rsp), %rax
	movss	(%rax,%r15,4), %xmm11
	cmpq	$24, -88(%rsp)
	jb	 .L3
	cmpq	%r13, %rdx
	jae	 .L4
	cmpq	%rcx, %r8
	jbe	 .L4
.L3:
	xorl	%esi, %esi
	movl	-116(%rsp), %r10d
	nopl	(%rax)
.L5:
	movss	(%rcx,%rsi,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	(%rdx,%rsi,4), %xmm0
	movss	%xmm0, (%rdx,%rsi,4)
	movss	4(%rcx,%rsi,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	4(%rdx,%rsi,4), %xmm0
	movss	%xmm0, 4(%rdx,%rsi,4)
	movss	8(%rcx,%rsi,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	8(%rdx,%rsi,4), %xmm0
	movss	%xmm0, 8(%rdx,%rsi,4)
	movss	12(%rcx,%rsi,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	12(%rdx,%rsi,4), %xmm0
	movss	%xmm0, 12(%rdx,%rsi,4)
	movss	16(%rcx,%rsi,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	16(%rdx,%rsi,4), %xmm0
	movss	%xmm0, 16(%rdx,%rsi,4)
	movss	20(%rcx,%rsi,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	20(%rdx,%rsi,4), %xmm0
	movss	%xmm0, 20(%rdx,%rsi,4)
	movss	24(%rcx,%rsi,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	24(%rdx,%rsi,4), %xmm0
	movss	%xmm0, 24(%rdx,%rsi,4)
	movss	28(%rcx,%rsi,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	28(%rdx,%rsi,4), %xmm0
	movss	%xmm0, 28(%rdx,%rsi,4)
	addq	$8, %rsi
	cmpq	%rdi, %rsi
	jb	 .L5
.L12:
	cmpl	%r10d, %r12d
	jae	 .L6
	movq	%rdi, %rax
	cmpq	$8, -104(%rsp)
	jb	 .L7
	cmpq	24(%rsp), %r8
	jae	 .L8
	addq	%r9, %r11
	movq	-112(%rsp), %rax
	leaq	(%rax,%r11,4), %rsi
	movq	%rdi, %rax
	cmpq	%rsi, %r13
	jb	 .L7
.L8:
	movaps	%xmm11, %xmm1
	shufps	$0, %xmm11, %xmm1
	cmpq	$8, (%rsp)
	jae	 .L9
	xorl	%esi, %esi
	jmp	 .L10
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movl	%r12d, %eax
	movaps	%xmm11, %xmm0
	shufps	$0, %xmm11, %xmm0
	movaps	%xmm0, -48(%rsp)
	movq	-64(%rsp), %r12
	xorl	%r10d, %r10d
	nopl	(%rax)
.L11:
	movss	-28(%rbp,%r10), %xmm0
	movss	-60(%rbp,%r10), %xmm1
	unpcklps	%xmm0, %xmm1
	movss	-92(%rbp,%r10), %xmm0
	movss	-124(%rbp,%r10), %xmm9
	unpcklps	%xmm0, %xmm9
	movlhps	%xmm1, %xmm9
	movss	-120(%rbp,%r10), %xmm13
	movss	-116(%rbp,%r10), %xmm12
	movss	-112(%rbp,%r10), %xmm10
	movss	96(%rdx,%r10), %xmm0
	movss	64(%rdx,%r10), %xmm1
	unpcklps	%xmm0, %xmm1
	movss	32(%rdx,%r10), %xmm0
	movss	(%rdx,%r10), %xmm2
	unpcklps	%xmm0, %xmm2
	movlhps	%xmm1, %xmm2
	movss	4(%rdx,%r10), %xmm0
	movss	8(%rdx,%r10), %xmm3
	movss	12(%rdx,%r10), %xmm1
	movaps	-48(%rsp), %xmm4
	mulps	%xmm4, %xmm9
	addps	%xmm2, %xmm9
	movss	-24(%rbp,%r10), %xmm2
	movss	-56(%rbp,%r10), %xmm5
	unpcklps	%xmm2, %xmm5
	movss	-88(%rbp,%r10), %xmm2
	unpcklps	%xmm2, %xmm13
	movlhps	%xmm5, %xmm13
	movss	100(%rdx,%r10), %xmm2
	movss	68(%rdx,%r10), %xmm5
	unpcklps	%xmm2, %xmm5
	movss	36(%rdx,%r10), %xmm2
	unpcklps	%xmm2, %xmm0
	movlhps	%xmm5, %xmm0
	mulps	%xmm4, %xmm13
	addps	%xmm0, %xmm13
	movss	-20(%rbp,%r10), %xmm0
	movss	-52(%rbp,%r10), %xmm2
	unpcklps	%xmm0, %xmm2
	movss	-84(%rbp,%r10), %xmm0
	unpcklps	%xmm0, %xmm12
	movlhps	%xmm2, %xmm12
	movss	104(%rdx,%r10), %xmm0
	movss	72(%rdx,%r10), %xmm2
	unpcklps	%xmm0, %xmm2
	movss	40(%rdx,%r10), %xmm0
	unpcklps	%xmm0, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm4, %xmm12
	addps	%xmm3, %xmm12
	movss	-16(%rbp,%r10), %xmm0
	movss	-48(%rbp,%r10), %xmm2
	unpcklps	%xmm0, %xmm2
	movss	-80(%rbp,%r10), %xmm0
	unpcklps	%xmm0, %xmm10
	movlhps	%xmm2, %xmm10
	movss	108(%rdx,%r10), %xmm0
	movss	76(%rdx,%r10), %xmm2
	unpcklps	%xmm0, %xmm2
	movss	44(%rdx,%r10), %xmm0
	unpcklps	%xmm0, %xmm1
	movlhps	%xmm2, %xmm1
	mulps	%xmm4, %xmm10
	addps	%xmm1, %xmm10
	movss	-12(%rbp,%r10), %xmm0
	movss	-44(%rbp,%r10), %xmm1
	unpcklps	%xmm0, %xmm1
	movss	-76(%rbp,%r10), %xmm2
	movss	-108(%rbp,%r10), %xmm8
	unpcklps	%xmm2, %xmm8
	movlhps	%xmm1, %xmm8
	movss	112(%rdx,%r10), %xmm1
	movss	80(%rdx,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	48(%rdx,%r10), %xmm1
	movss	16(%rdx,%r10), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm4, %xmm8
	addps	%xmm3, %xmm8
	movss	-8(%rbp,%r10), %xmm1
	movss	-40(%rbp,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%rbp,%r10), %xmm1
	movss	-104(%rbp,%r10), %xmm7
	unpcklps	%xmm1, %xmm7
	movlhps	%xmm2, %xmm7
	movss	116(%rdx,%r10), %xmm1
	movss	84(%rdx,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	52(%rdx,%r10), %xmm1
	movss	20(%rdx,%r10), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm4, %xmm7
	addps	%xmm3, %xmm7
	movss	-4(%rbp,%r10), %xmm1
	movss	-36(%rbp,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-68(%rbp,%r10), %xmm3
	movss	-100(%rbp,%r10), %xmm1
	unpcklps	%xmm3, %xmm1
	movlhps	%xmm2, %xmm1
	movss	120(%rdx,%r10), %xmm2
	movss	88(%rdx,%r10), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	56(%rdx,%r10), %xmm2
	movss	24(%rdx,%r10), %xmm5
	unpcklps	%xmm2, %xmm5
	movlhps	%xmm3, %xmm5
	mulps	%xmm4, %xmm1
	addps	%xmm5, %xmm1
	movss	(%rbp,%r10), %xmm2
	movss	-32(%rbp,%r10), %xmm5
	unpcklps	%xmm2, %xmm5
	movss	-64(%rbp,%r10), %xmm2
	movss	-96(%rbp,%r10), %xmm3
	unpcklps	%xmm2, %xmm3
	movlhps	%xmm5, %xmm3
	movss	124(%rdx,%r10), %xmm2
	movss	92(%rdx,%r10), %xmm5
	unpcklps	%xmm2, %xmm5
	movss	60(%rdx,%r10), %xmm2
	movss	28(%rdx,%r10), %xmm6
	unpcklps	%xmm2, %xmm6
	movlhps	%xmm5, %xmm6
	mulps	%xmm4, %xmm3
	addps	%xmm6, %xmm3
	movaps	%xmm10, %xmm2
	movlhps	%xmm12, %xmm2
	movaps	%xmm9, %xmm14
	unpcklps	%xmm13, %xmm14
	shufps	$36, %xmm2, %xmm14
	movaps	%xmm3, %xmm2
	movlhps	%xmm1, %xmm2
	movaps	%xmm8, %xmm6
	unpcklps	%xmm7, %xmm6
	shufps	$36, %xmm2, %xmm6
	movaps	%xmm12, %xmm4
	unpcklps	%xmm10, %xmm4
	movaps	%xmm13, %xmm2
	shufps	$17, %xmm9, %xmm2
	shufps	$226, %xmm4, %xmm2
	movaps	%xmm1, %xmm4
	unpcklps	%xmm3, %xmm4
	movaps	%xmm7, %xmm5
	shufps	$17, %xmm8, %xmm5
	shufps	$226, %xmm4, %xmm5
	movaps	%xmm10, %xmm4
	unpckhpd	%xmm12, %xmm4
	movaps	%xmm9, %xmm0
	unpckhps	%xmm13, %xmm0
	shufps	$36, %xmm4, %xmm0
	movaps	%xmm3, %xmm4
	unpckhpd	%xmm1, %xmm4
	movaps	%xmm8, %xmm15
	unpckhps	%xmm7, %xmm15
	shufps	$36, %xmm4, %xmm15
	unpckhps	%xmm10, %xmm12
	shufps	$51, %xmm9, %xmm13
	shufps	$226, %xmm12, %xmm13
	unpckhps	%xmm3, %xmm1
	shufps	$51, %xmm8, %xmm7
	shufps	$226, %xmm1, %xmm7
	movups	%xmm7, 112(%rdx,%r10)
	movups	%xmm13, 96(%rdx,%r10)
	movups	%xmm15, 80(%rdx,%r10)
	movups	%xmm0, 64(%rdx,%r10)
	movups	%xmm5, 48(%rdx,%r10)
	movups	%xmm2, 32(%rdx,%r10)
	movups	%xmm6, 16(%rdx,%r10)
	movups	%xmm14, (%rdx,%r10)
	subq	$-128, %r10
	addq	$-4, %r12
	jne	 .L11
	movq	8(%rsp), %rsi
	movq	-64(%rsp), %rbx
	cmpq	%rbx, 16(%rsp)
	movl	-116(%rsp), %r10d
	movl	%eax, %r12d
	jne	 .L5
	jmp	 .L12
.L9:
	movq	-32(%rsp), %rbx
	xorl	%esi, %esi
	nop
.L13:
	movups	(%r13,%rsi,4), %xmm0
	movups	16(%r13,%rsi,4), %xmm2
	mulps	%xmm1, %xmm0
	movups	-48(%r14,%rsi,4), %xmm3
	addps	%xmm0, %xmm3
	movups	-32(%r14,%rsi,4), %xmm0
	movups	-16(%r14,%rsi,4), %xmm4
	movups	(%r14,%rsi,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm0, %xmm2
	movups	%xmm3, -48(%r14,%rsi,4)
	movups	%xmm2, -32(%r14,%rsi,4)
	movups	32(%r13,%rsi,4), %xmm0
	movups	48(%r13,%rsi,4), %xmm2
	mulps	%xmm1, %xmm0
	addps	%xmm4, %xmm0
	mulps	%xmm1, %xmm2
	addps	%xmm5, %xmm2
	movups	%xmm0, -16(%r14,%rsi,4)
	movups	%xmm2, (%r14,%rsi,4)
	addq	$16, %rsi
	addq	$-2, %rbx
	jne	 .L13
.L10:
	testb	$1, -8(%rsp)
	je	 .L14
	addq	%rdi, %rsi
	movups	(%rcx,%rsi,4), %xmm0
	movups	16(%rcx,%rsi,4), %xmm2
	movups	(%rdx,%rsi,4), %xmm3
	movups	16(%rdx,%rsi,4), %xmm4
	mulps	%xmm1, %xmm0
	addps	%xmm3, %xmm0
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	movups	%xmm0, (%rdx,%rsi,4)
	movups	%xmm2, 16(%rdx,%rsi,4)
.L14:
	movq	-24(%rsp), %rax
	movq	-16(%rsp), %rsi
	cmpq	%rsi, -104(%rsp)
	je	 .L6
	nop
.L7:
	movl	%r10d, %ebx
	subl	%eax, %ebx
	movq	%rax, %rsi
	testb	$1, %bl
	je	 .L15
	movss	(%rcx,%rax,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	(%rdx,%rax,4), %xmm0
	movss	%xmm0, (%rdx,%rax,4)
	leaq	1(%rax), %rsi
.L15:
	notq	%rax
	cmpq	32(%rsp), %rax
	je	 .L6
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L16:
	movss	(%rcx,%rsi,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	(%rdx,%rsi,4), %xmm0
	movss	%xmm0, (%rdx,%rsi,4)
	movss	4(%rcx,%rsi,4), %xmm0
	mulss	%xmm11, %xmm0
	addss	4(%rdx,%rsi,4), %xmm0
	movss	%xmm0, 4(%rdx,%rsi,4)
	addq	$2, %rsi
	cmpq	%rsi, %r9
	jne	 .L16
	jmp	 .L6
.L1:
	cmpl	%eax, %r12d
	jae	 .L0
	movl	%r12d, %r11d
	movl	%esi, %r14d
	movslq	-116(%rsp), %rsi
	leaq	(%rcx,%r11,4), %rbp
	leaq	(%rcx,%rsi,4), %rbx
	movq	%rsi, %r13
	subq	%r11, %r13
	leaq	-8(%r13), %rax
	movq	%rax, -48(%rsp)
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movq	%r13, %rax
	andq	$-8, %rax
	movq	%rax, -88(%rsp)
	addq	%r11, %rax
	movq	%rax, -96(%rsp)
	movq	%rdx, %rax
	movq	%rdx, -80(%rsp)
	andq	$-2, %rdx
	movq	%rdx, -104(%rsp)
	movq	%rsi, %r8
	negq	%r8
	movq	-112(%rsp), %r9
	leaq	(%r9,%r11,4), %r12
	addq	$48, %r12
	movq	-72(%rsp), %rax
	leaq	(,%rax,4), %r15
	xorl	%r10d, %r10d
	jmp	 .L17
	nopl	(%rax)
.L24:
	addq	%r15, %r9
	addq	$1, %r10
	addq	%r15, %r12
	cmpq	%r14, %r10
	je	 .L0
.L17:
	movq	-56(%rsp), %rax
	movss	(%rax,%r10,4), %xmm0
	movq	%r11, %rax
	cmpq	$8, %r13
	jb	 .L18
	movq	%r10, %rax
	imulq	-72(%rsp), %rax
	leaq	(%rax,%r11), %rdi
	movq	-112(%rsp), %rdx
	leaq	(%rdx,%rdi,4), %rdi
	cmpq	%rbx, %rdi
	jae	 .L19
	addq	%rsi, %rax
	movq	-112(%rsp), %rdx
	leaq	(%rdx,%rax,4), %rdi
	movq	%r11, %rax
	cmpq	%rdi, %rbp
	jb	 .L18
.L19:
	movq	%r14, %rdx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	cmpq	$8, -48(%rsp)
	jae	 .L20
	xorl	%r14d, %r14d
	jmp	 .L21
.L20:
	movq	-104(%rsp), %rdi
	xorl	%r14d, %r14d
	nopl	(%rax)
.L22:
	movups	(%rbp,%r14,4), %xmm2
	movups	16(%rbp,%r14,4), %xmm3
	mulps	%xmm1, %xmm2
	movups	-48(%r12,%r14,4), %xmm4
	addps	%xmm2, %xmm4
	movups	-32(%r12,%r14,4), %xmm2
	movups	-16(%r12,%r14,4), %xmm5
	movups	(%r12,%r14,4), %xmm6
	mulps	%xmm1, %xmm3
	addps	%xmm2, %xmm3
	movups	%xmm4, -48(%r12,%r14,4)
	movups	%xmm3, -32(%r12,%r14,4)
	movups	32(%rbp,%r14,4), %xmm2
	movups	48(%rbp,%r14,4), %xmm3
	mulps	%xmm1, %xmm2
	addps	%xmm5, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm6, %xmm3
	movups	%xmm2, -16(%r12,%r14,4)
	movups	%xmm3, (%r12,%r14,4)
	addq	$16, %r14
	addq	$-2, %rdi
	jne	 .L22
.L21:
	testb	$1, -80(%rsp)
	je	 .L23
	addq	%r11, %r14
	movups	(%rcx,%r14,4), %xmm2
	movups	16(%rcx,%r14,4), %xmm3
	movups	(%r9,%r14,4), %xmm4
	movups	16(%r9,%r14,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%r9,%r14,4)
	movups	%xmm3, 16(%r9,%r14,4)
.L23:
	movq	-96(%rsp), %rax
	cmpq	-88(%rsp), %r13
	movq	%rdx, %r14
	je	 .L24
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L18:
	movl	-116(%rsp), %edx
	subl	%eax, %edx
	movq	%rax, %rdi
	testb	$1, %dl
	je	 .L25
	movss	(%rcx,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%r9,%rax,4), %xmm1
	movss	%xmm1, (%r9,%rax,4)
	leaq	1(%rax), %rdi
.L25:
	notq	%rax
	cmpq	%r8, %rax
	je	 .L24
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L26:
	movss	(%rcx,%rdi,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%r9,%rdi,4), %xmm1
	movss	%xmm1, (%r9,%rdi,4)
	movss	4(%rcx,%rdi,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%r9,%rdi,4), %xmm1
	movss	%xmm1, 4(%r9,%rdi,4)
	addq	$2, %rdi
	cmpq	%rdi, %rsi
	jne	 .L26
	jmp	 .L24
.L0:
	addq	$40, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq