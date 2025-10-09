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
	movl	%esi, %eax
	orl	%edi, %eax
	orl	%eax, %edx
	testb	$31, %dl
	je	 .L1
	cmpq	$8, %rcx
	jae	 .L2
	xorl	%eax, %eax
.L16:
	movq	%rax, %rdx
	notq	%rdx
	testb	$1, %cl
	je	 .L3
	movss	(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%r8,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	orq	$1, %rax
.L3:
	movq	%rcx, %r10
	addq	%rcx, %rdx
	je	 .L4
nopw	%cs:(%rax,%rax)
.L5:
	movss	(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%r8,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	movss	4(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%r8,%rax,4), %xmm1
	movss	%xmm1, 4(%rdi,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %rcx
	jne	 .L5
	movq	%rcx, %r10
	jmp	 .L4
.L1:
	xorl	%r10d, %r10d
.L4:
	leaq	8(%r10), %rbx
	cmpq	%rcx, %rbx
	ja	 .L6
	movq	%rcx, %r9
	subq	%r10, %r9
	andq	$-8, %r9
	addq	%r10, %r9
	cmpq	%r9, %r10
	jae	 .L6
	cmpq	%rbx, %r9
	movq	%rbx, %r11
	cmovaq	%r9, %r11
	movq	%r10, %r14
	notq	%r14
	addq	%r14, %r11
	cmpq	$24, %r11
	jae	 .L7
	movq	%r10, %rax
	nop
.L8:
	movss	(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%r8,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	movss	4(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%r8,%rax,4), %xmm1
	movss	%xmm1, 4(%rdi,%rax,4)
	movss	8(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	8(%r8,%rax,4), %xmm1
	movss	%xmm1, 8(%rdi,%rax,4)
	movss	12(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	12(%r8,%rax,4), %xmm1
	movss	%xmm1, 12(%rdi,%rax,4)
	movss	16(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	16(%r8,%rax,4), %xmm1
	movss	%xmm1, 16(%rdi,%rax,4)
	movss	20(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	20(%r8,%rax,4), %xmm1
	movss	%xmm1, 20(%rdi,%rax,4)
	movss	24(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	24(%r8,%rax,4), %xmm1
	movss	%xmm1, 24(%rdi,%rax,4)
	movss	28(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	28(%r8,%rax,4), %xmm1
	movss	%xmm1, 28(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%r9, %rax
	jb	 .L8
.L39:
	cmpq	%rcx, %rax
	jb	 .L9
	jmp	 .L0
.L6:
	movq	%r10, %rax
	cmpq	%rcx, %rax
	jae	 .L0
.L9:
	movq	%rcx, %r11
	subq	%rax, %r11
	cmpq	$8, %r11
	jb	 .L10
	leaq	(%rdi,%rax,4), %rdx
	leaq	(%rdi,%rcx,4), %rbp
	leaq	(%rsi,%rax,4), %r9
	leaq	(%rsi,%rcx,4), %rbx
	leaq	(%r8,%rax,4), %r10
	leaq	(%r8,%rcx,4), %r14
	cmpq	%rbx, %rdx
	setb	%r15b
	cmpq	%rbp, %r9
	setb	%bl
	cmpq	%r14, %rdx
	setb	%dl
	cmpq	%rbp, %r10
	setb	%r9b
	testb	%bl, %r15b
	jne	 .L10
	andb	%r9b, %dl
	jne	 .L10
	movq	%r11, %r9
	andq	$-8, %r9
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-8(%r9), %rdx
	movq	%rdx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rdx, %rdx
	je	 .L11
	movq	%r10, %rbp
	andq	$-2, %rbp
	leaq	(%rdi,%rax,4), %r14
	addq	$48, %r14
	leaq	(%r8,%rax,4), %r15
	addq	$48, %r15
	leaq	(%rsi,%rax,4), %rdx
	addq	$48, %rdx
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L12:
	movups	-48(%rdx,%rbx,4), %xmm2
	movups	-32(%rdx,%rbx,4), %xmm3
	movups	-48(%r15,%rbx,4), %xmm4
	movups	-32(%r15,%rbx,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, -48(%r14,%rbx,4)
	movups	%xmm3, -32(%r14,%rbx,4)
	movups	-16(%rdx,%rbx,4), %xmm2
	movups	(%rdx,%rbx,4), %xmm3
	movups	-16(%r15,%rbx,4), %xmm4
	movups	(%r15,%rbx,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, -16(%r14,%rbx,4)
	movups	%xmm3, (%r14,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rbp
	jne	 .L12
	testb	$1, %r10b
	je	 .L13
.L41:
	addq	%rax, %rbx
	movups	(%rsi,%rbx,4), %xmm2
	movups	16(%rsi,%rbx,4), %xmm3
	movups	(%r8,%rbx,4), %xmm4
	movups	16(%r8,%rbx,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%rdi,%rbx,4)
	movups	%xmm3, 16(%rdi,%rbx,4)
.L13:
	cmpq	%r9, %r11
	je	 .L0
	addq	%r9, %rax
.L10:
	movl	%ecx, %ebp
	subl	%eax, %ebp
	movq	%rax, %rdx
	notq	%rdx
	testb	$1, %bpl
	je	 .L14
	movss	(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%r8,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	addq	$1, %rax
.L14:
	addq	%rcx, %rdx
	je	 .L0
	nopw	(%rax,%rax)
.L15:
	movss	(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%r8,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	movss	4(%rsi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%r8,%rax,4), %xmm1
	movss	%xmm1, 4(%rdi,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %rcx
	jne	 .L15
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.L2:
	leaq	(%rdi,%rcx,4), %rax
	leaq	(%rsi,%rcx,4), %rdx
	cmpq	%rdi, %rdx
	seta	%r10b
	leaq	(%r8,%rcx,4), %rdx
	cmpq	%rsi, %rax
	seta	%bl
	cmpq	%rdi, %rdx
	seta	%dl
	cmpq	%r8, %rax
	seta	%r9b
	xorl	%eax, %eax
	testb	%bl, %r10b
	jne	 .L16
	andb	%r9b, %dl
	jne	 .L16
	movq	%rcx, %rax
	andq	$-8, %rax
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-8(%rax), %rdx
	movq	%rdx, %rbx
	shrq	$3, %rbx
	addq	$1, %rbx
	testq	%rdx, %rdx
	je	 .L17
	movq	%rbx, %rbp
	andq	$-2, %rbp
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
.L18:
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	(%r8,%rdx,4), %xmm4
	movups	16(%r8,%rdx,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
	movups	32(%rsi,%rdx,4), %xmm2
	movups	48(%rsi,%rdx,4), %xmm3
	movups	32(%r8,%rdx,4), %xmm4
	movups	48(%r8,%rdx,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, 32(%rdi,%rdx,4)
	movups	%xmm3, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rbp
	jne	 .L18
	testb	$1, %bl
	je	 .L19
.L40:
	movups	(%rsi,%rdx,4), %xmm2
	movups	16(%rsi,%rdx,4), %xmm3
	movups	(%r8,%rdx,4), %xmm4
	movups	16(%r8,%rdx,4), %xmm5
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	movups	%xmm2, (%rdi,%rdx,4)
	movups	%xmm3, 16(%rdi,%rdx,4)
.L19:
	movq	%rcx, %r10
	cmpq	%rcx, %rax
	jne	 .L16
	jmp	 .L4
.L7:
	cmpq	%rbx, %r9
	movq	%rbx, %rax
	cmovaq	%r9, %rax
	addq	%r14, %rax
	shrq	$3, %rax
	leaq	(%rdi,%r10,4), %r15
	addq	$24, %r15
	movl	$32, %edx
	mulq	%rdx
	seto	%r12b
	leaq	(%rdi,%r10,4), %rdx
	leaq	(%rax,%rdx), %rbp
	addq	$24, %rbp
	cmpq	%r15, %rbp
	jb	 .L20
	testb	%r12b, %r12b
	jne	 .L21
	leaq	(%rdi,%r10,4), %r15
	addq	$28, %r15
	leaq	(%rax,%rdx), %rbp
	addq	$28, %rbp
	cmpq	%r15, %rbp
	jb	 .L22
	testb	%r12b, %r12b
	jne	 .L23
	leaq	(%rdi,%r10,4), %r15
	addq	$20, %r15
	leaq	(%rax,%rdx), %rbp
	addq	$20, %rbp
	cmpq	%r15, %rbp
	jb	 .L24
	testb	%r12b, %r12b
	jne	 .L25
	leaq	(%rdi,%r10,4), %r15
	addq	$16, %r15
	leaq	(%rax,%rdx), %rbp
	addq	$16, %rbp
	cmpq	%r15, %rbp
	jb	 .L26
	testb	%r12b, %r12b
	jne	 .L27
	leaq	(%rdi,%r10,4), %r15
	addq	$12, %r15
	leaq	(%rax,%rdx), %rbp
	addq	$12, %rbp
	cmpq	%r15, %rbp
	jb	 .L28
	testb	%r12b, %r12b
	jne	 .L29
	leaq	(%rdi,%r10,4), %r15
	addq	$8, %r15
	leaq	(%rax,%rdx), %rbp
	addq	$8, %rbp
	cmpq	%r15, %rbp
	jb	 .L30
	testb	%r12b, %r12b
	jne	 .L31
	leaq	(%rdi,%r10,4), %r15
	addq	$4, %r15
	leaq	(%rax,%rdx), %rbp
	addq	$4, %rbp
	cmpq	%r15, %rbp
	jb	 .L32
	testb	%r12b, %r12b
	jne	 .L33
	addq	%rdx, %rax
	cmpq	%rdx, %rax
	jb	 .L34
	testb	%r12b, %r12b
	jne	 .L35
	cmpq	%rbx, %r9
	cmovaq	%r9, %rbx
	addq	%r14, %rbx
	movabsq	$4611686018427387896, %rax
	andq	%rbx, %rax
	addq	%r10, %rax
	leaq	(%rdi,%rax,4), %rbx
	addq	$32, %rbx
	leaq	(%rsi,%r10,4), %r14
	leaq	(%rsi,%rax,4), %rbp
	addq	$32, %rbp
	leaq	(%r8,%r10,4), %r15
	leaq	(%r8,%rax,4), %rax
	addq	$32, %rax
	cmpq	%rbp, %rdx
	setb	%bpl
	cmpq	%rbx, %r14
	setb	%r14b
	cmpq	%rax, %rdx
	setb	%al
	cmpq	%rbx, %r15
	setb	%dl
	testb	%r14b, %bpl
	jne	 .L36
	andb	%dl, %al
	jne	 .L37
	shrq	$3, %r11
	addq	$1, %r11
	movabsq	$4611686018427387902, %r14
	addq	$-2, %r14
	andq	%r11, %r14
	leaq	(%r10,%r14,8), %rax
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movaps	%xmm1, -16(%rsp)
	shlq	$2, %r10
	leaq	124(%r8), %rbx
	leaq	124(%rsi), %rdx
	movq	%r14, %r15
	nop
.L38:
	movss	-28(%rdx,%r10), %xmm1
	movss	-60(%rdx,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%rdx,%r10), %xmm1
	movss	-124(%rdx,%r10), %xmm9
	unpcklps	%xmm1, %xmm9
	movlhps	%xmm2, %xmm9
	movss	-120(%rdx,%r10), %xmm12
	movss	-116(%rdx,%r10), %xmm11
	movss	-112(%rdx,%r10), %xmm10
	movss	-28(%rbx,%r10), %xmm1
	movss	-60(%rbx,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%rbx,%r10), %xmm1
	movss	-124(%rbx,%r10), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movss	-120(%rbx,%r10), %xmm2
	movss	-116(%rbx,%r10), %xmm3
	movss	-112(%rbx,%r10), %xmm1
	movaps	-16(%rsp), %xmm13
	mulps	%xmm13, %xmm9
	addps	%xmm4, %xmm9
	movss	-24(%rdx,%r10), %xmm4
	movss	-56(%rdx,%r10), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	-88(%rdx,%r10), %xmm4
	unpcklps	%xmm4, %xmm12
	movlhps	%xmm5, %xmm12
	movss	-24(%rbx,%r10), %xmm4
	movss	-56(%rbx,%r10), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	-88(%rbx,%r10), %xmm4
	unpcklps	%xmm4, %xmm2
	movlhps	%xmm5, %xmm2
	mulps	%xmm13, %xmm12
	addps	%xmm2, %xmm12
	movss	-20(%rdx,%r10), %xmm2
	movss	-52(%rdx,%r10), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	-84(%rdx,%r10), %xmm2
	unpcklps	%xmm2, %xmm11
	movlhps	%xmm4, %xmm11
	movss	-20(%rbx,%r10), %xmm2
	movss	-52(%rbx,%r10), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	-84(%rbx,%r10), %xmm2
	unpcklps	%xmm2, %xmm3
	movlhps	%xmm4, %xmm3
	mulps	%xmm13, %xmm11
	addps	%xmm3, %xmm11
	movss	-16(%rdx,%r10), %xmm2
	movss	-48(%rdx,%r10), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-80(%rdx,%r10), %xmm2
	unpcklps	%xmm2, %xmm10
	movlhps	%xmm3, %xmm10
	movss	-16(%rbx,%r10), %xmm2
	movss	-48(%rbx,%r10), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-80(%rbx,%r10), %xmm2
	unpcklps	%xmm2, %xmm1
	movlhps	%xmm3, %xmm1
	mulps	%xmm13, %xmm10
	addps	%xmm1, %xmm10
	movss	-12(%rdx,%r10), %xmm1
	movss	-44(%rdx,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%rdx,%r10), %xmm1
	movss	-108(%rdx,%r10), %xmm8
	unpcklps	%xmm1, %xmm8
	movlhps	%xmm2, %xmm8
	movss	-12(%rbx,%r10), %xmm1
	movss	-44(%rbx,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%rbx,%r10), %xmm1
	movss	-108(%rbx,%r10), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm13, %xmm8
	addps	%xmm3, %xmm8
	movss	-8(%rdx,%r10), %xmm1
	movss	-40(%rdx,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%rdx,%r10), %xmm1
	movss	-104(%rdx,%r10), %xmm7
	unpcklps	%xmm1, %xmm7
	movlhps	%xmm2, %xmm7
	movss	-8(%rbx,%r10), %xmm1
	movss	-40(%rbx,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%rbx,%r10), %xmm1
	movss	-104(%rbx,%r10), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm13, %xmm7
	addps	%xmm3, %xmm7
	movss	-4(%rdx,%r10), %xmm1
	movss	-36(%rdx,%r10), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-68(%rdx,%r10), %xmm3
	movss	-100(%rdx,%r10), %xmm1
	unpcklps	%xmm3, %xmm1
	movlhps	%xmm2, %xmm1
	movss	-4(%rbx,%r10), %xmm2
	movss	-36(%rbx,%r10), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-68(%rbx,%r10), %xmm2
	movss	-100(%rbx,%r10), %xmm5
	unpcklps	%xmm2, %xmm5
	movlhps	%xmm3, %xmm5
	mulps	%xmm13, %xmm1
	addps	%xmm5, %xmm1
	movss	(%rdx,%r10), %xmm2
	movss	-32(%rdx,%r10), %xmm5
	unpcklps	%xmm2, %xmm5
	movss	-64(%rdx,%r10), %xmm2
	movss	-96(%rdx,%r10), %xmm3
	unpcklps	%xmm2, %xmm3
	movlhps	%xmm5, %xmm3
	movss	(%rbx,%r10), %xmm2
	movss	-32(%rbx,%r10), %xmm5
	unpcklps	%xmm2, %xmm5
	movss	-64(%rbx,%r10), %xmm2
	movss	-96(%rbx,%r10), %xmm6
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
	movups	%xmm7, 112(%rdi,%r10)
	movups	%xmm12, 96(%rdi,%r10)
	movups	%xmm14, 80(%rdi,%r10)
	movups	%xmm6, 64(%rdi,%r10)
	movups	%xmm4, 48(%rdi,%r10)
	movups	%xmm2, 32(%rdi,%r10)
	movups	%xmm15, 16(%rdi,%r10)
	movups	%xmm13, (%rdi,%r10)
	subq	$-128, %r10
	addq	$-4, %r15
	jne	 .L38
	cmpq	%r14, %r11
	jne	 .L8
	jmp	 .L39
.L17:
	xorl	%edx, %edx
	testb	$1, %bl
	jne	 .L40
	jmp	 .L19
.L11:
	xorl	%ebx, %ebx
	testb	$1, %r10b
	jne	 .L41
	jmp	 .L13
.L34:
	movq	%r10, %rax
	jmp	 .L8
.L35:
	movq	%r10, %rax
	jmp	 .L8
.L36:
	movq	%r10, %rax
	jmp	 .L8
.L37:
	movq	%r10, %rax
	jmp	 .L8
.L32:
	movq	%r10, %rax
	jmp	 .L8
.L33:
	movq	%r10, %rax
	jmp	 .L8
.L30:
	movq	%r10, %rax
	jmp	 .L8
.L31:
	movq	%r10, %rax
	jmp	 .L8
.L28:
	movq	%r10, %rax
	jmp	 .L8
.L29:
	movq	%r10, %rax
	jmp	 .L8
.L26:
	movq	%r10, %rax
	jmp	 .L8
.L27:
	movq	%r10, %rax
	jmp	 .L8
.L24:
	movq	%r10, %rax
	jmp	 .L8
.L25:
	movq	%r10, %rax
	jmp	 .L8
.L20:
	movq	%r10, %rax
	jmp	 .L8
.L21:
	movq	%r10, %rax
	jmp	 .L8
.L22:
	movq	%r10, %rax
	jmp	 .L8
.L23:
	movq	%r10, %rax
	jmp	 .L8