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
	cmpl	$7, %ecx
	ja	 .L1
	movss	(%rdx), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi)
	cmpl	$1, %ecx
	je	 .L0
	movss	4(%rdx), %xmm1
	mulss	%xmm0, %xmm1
	movss	4(%rsi), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 4(%rdi)
	cmpl	$2, %ecx
	je	 .L0
	movss	8(%rdx), %xmm1
	mulss	%xmm0, %xmm1
	movss	8(%rsi), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 8(%rdi)
	cmpl	$3, %ecx
	je	 .L0
	movss	12(%rdx), %xmm1
	mulss	%xmm0, %xmm1
	movss	12(%rsi), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 12(%rdi)
	cmpl	$4, %ecx
	je	 .L0
	movss	16(%rdx), %xmm1
	mulss	%xmm0, %xmm1
	movss	16(%rsi), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 16(%rdi)
	cmpl	$5, %ecx
	je	 .L0
	movss	20(%rdx), %xmm1
	mulss	%xmm0, %xmm1
	movss	20(%rsi), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 20(%rdi)
	cmpl	$6, %ecx
	je	 .L0
	mulss	24(%rdx), %xmm0
	mulss	24(%rsi), %xmm7
	addss	%xmm0, %xmm7
	movss	%xmm7, 24(%rdi)
	jmp	 .L0
.L1:
	cmpq	%rdx, %rsi
	jae	 .L2
	cmpq	%rsi, %rdi
	jb	 .L3
	cmpq	%rdi, %rdx
	jb	 .L3
	leal	-1(%rcx), %eax
	cmpl	$7, %eax
	jae	 .L4
.L21:
	movq	%rax, %r10
.L23:
	movq	%r10, %rbx
	testb	$1, %r10b
	jne	 .L5
	movss	(%rdx,%r10,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%r10,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%r10,4)
	leaq	-1(%r10), %rbx
.L5:
	movl	$4294967295, %eax
	testq	%r10, %r10
	je	 .L6
nopw	%cs:(%rax,%rax)
	nop
.L7:
	movss	(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rbx,4)
	movss	-4(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	-4(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, -4(%rdi,%rbx,4)
	addq	$-2, %rbx
	cmpq	$-1, %rbx
	jne	 .L7
	jmp	 .L6
.L2:
	movl	%ecx, %r8d
	cmpl	$8, %ecx
	jae	 .L8
	xorl	%ebx, %ebx
.L14:
	movq	%rbx, %r9
	notq	%r9
	testb	$1, %r8b
	je	 .L9
	movss	(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rbx,4)
	orq	$1, %rbx
.L9:
	movl	%ecx, %eax
	addq	%r8, %r9
	je	 .L6
	nopl	(%rax)
.L10:
	movss	(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rbx,4)
	movss	4(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	4(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 4(%rdi,%rbx,4)
	addq	$2, %rbx
	cmpq	%rbx, %r8
	jne	 .L10
	jmp	 .L11
.L3:
	movl	%ecx, %r8d
	cmpl	$8, %ecx
	jae	 .L12
	xorl	%ebx, %ebx
	jmp	 .L13
.L8:
	leaq	(%rdi,%r8,4), %rbx
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	seta	%r10b
	leaq	(%rdx,%r8,4), %rax
	cmpq	%rsi, %rbx
	seta	%r11b
	cmpq	%rdi, %rax
	seta	%al
	cmpq	%rdx, %rbx
	seta	%r9b
	xorl	%ebx, %ebx
	testb	%r11b, %r10b
	jne	 .L14
	andb	%r9b, %al
	jne	 .L14
	movl	%r8d, %ebx
	andl	$-8, %ebx
	movaps	%xmm0, %xmm2
	shufps	$0, %xmm0, %xmm2
	movaps	%xmm7, %xmm1
	shufps	$0, %xmm7, %xmm1
	leaq	-8(%rbx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L15
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L16:
	movups	(%rsi,%rax,4), %xmm3
	movups	16(%rsi,%rax,4), %xmm4
	movups	(%rdx,%rax,4), %xmm5
	movups	16(%rdx,%rax,4), %xmm6
	mulps	%xmm2, %xmm5
	mulps	%xmm2, %xmm6
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	mulps	%xmm1, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm3, (%rdi,%rax,4)
	movups	%xmm4, 16(%rdi,%rax,4)
	movups	32(%rsi,%rax,4), %xmm3
	movups	48(%rsi,%rax,4), %xmm4
	movups	32(%rdx,%rax,4), %xmm5
	movups	48(%rdx,%rax,4), %xmm6
	mulps	%xmm2, %xmm5
	mulps	%xmm2, %xmm6
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	mulps	%xmm1, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm3, 32(%rdi,%rax,4)
	movups	%xmm4, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %r10
	jne	 .L16
	jmp	 .L17
.L12:
	leaq	(%rdi,%r8,4), %rbx
	leaq	(%rsi,%r8,4), %rax
	cmpq	%rdi, %rax
	seta	%r10b
	leaq	(%rdx,%r8,4), %rax
	cmpq	%rsi, %rbx
	seta	%r11b
	cmpq	%rdi, %rax
	seta	%al
	cmpq	%rdx, %rbx
	seta	%r9b
	xorl	%ebx, %ebx
	testb	%r11b, %r10b
	jne	 .L13
	andb	%r9b, %al
	jne	 .L13
	movl	%r8d, %ebx
	andl	$-8, %ebx
	movaps	%xmm0, %xmm2
	shufps	$0, %xmm0, %xmm2
	movaps	%xmm7, %xmm1
	shufps	$0, %xmm7, %xmm1
	leaq	-8(%rbx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L18
	movq	%r9, %r10
	andq	$-2, %r10
	xorl	%eax, %eax
	nopl	(%rax)
.L19:
	movups	(%rsi,%rax,4), %xmm3
	movups	16(%rsi,%rax,4), %xmm4
	movups	(%rdx,%rax,4), %xmm5
	movups	16(%rdx,%rax,4), %xmm6
	mulps	%xmm2, %xmm5
	mulps	%xmm2, %xmm6
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	mulps	%xmm1, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm3, (%rdi,%rax,4)
	movups	%xmm4, 16(%rdi,%rax,4)
	movups	32(%rsi,%rax,4), %xmm3
	movups	48(%rsi,%rax,4), %xmm4
	movups	32(%rdx,%rax,4), %xmm5
	movups	48(%rdx,%rax,4), %xmm6
	mulps	%xmm2, %xmm5
	mulps	%xmm2, %xmm6
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	mulps	%xmm1, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm3, 32(%rdi,%rax,4)
	movups	%xmm4, 48(%rdi,%rax,4)
	addq	$16, %rax
	addq	$-2, %r10
	jne	 .L19
	jmp	 .L20
.L4:
	leaq	(%rsi,%rax,4), %rbx
	addq	$4, %rbx
	cmpq	%rdi, %rbx
	seta	%r9b
	leaq	(%rdi,%rax,4), %r8
	addq	$4, %r8
	cmpq	%rsi, %r8
	seta	%r11b
	leaq	(%rdx,%rax,4), %rbx
	addq	$4, %rbx
	cmpq	%rdi, %rbx
	seta	%r10b
	cmpq	%rdx, %r8
	seta	%r8b
	testb	%r11b, %r9b
	jne	 .L21
	andb	%r8b, %r10b
	jne	 .L21
	leaq	1(%rax), %r8
	movq	%r8, %r9
	andq	$-8, %r9
	movq	%rax, %r10
	subq	%r9, %r10
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movaps	%xmm7, %xmm2
	shufps	$0, %xmm7, %xmm2
	movq	%r9, %r11
	negq	%r11
	leaq	(%rsi,%rax,4), %r14
	addq	$-12, %r14
	leaq	(%rdx,%rax,4), %r15
	addq	$-12, %r15
	leaq	(%rdi,%rax,4), %rbx
	addq	$-12, %rbx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L22:
	movups	-16(%r14,%rax,4), %xmm3
	movups	(%r14,%rax,4), %xmm4
	shufps	$27, %xmm4, %xmm4
	shufps	$27, %xmm3, %xmm3
	movups	-16(%r15,%rax,4), %xmm5
	movups	(%r15,%rax,4), %xmm6
	shufps	$27, %xmm6, %xmm6
	shufps	$27, %xmm5, %xmm5
	mulps	%xmm1, %xmm6
	mulps	%xmm1, %xmm5
	mulps	%xmm2, %xmm4
	addps	%xmm6, %xmm4
	mulps	%xmm2, %xmm3
	addps	%xmm5, %xmm3
	shufps	$27, %xmm4, %xmm4
	movups	%xmm4, (%rbx,%rax,4)
	shufps	$27, %xmm3, %xmm3
	movups	%xmm3, -16(%rbx,%rax,4)
	addq	$-8, %rax
	cmpq	%rax, %r11
	jne	 .L22
	movl	$4294967295, %eax
	cmpq	%r9, %r8
	jne	 .L23
	jmp	 .L6
.L15:
	xorl	%eax, %eax
.L17:
	testb	$1, %r9b
	je	 .L24
	movups	(%rsi,%rax,4), %xmm3
	movups	16(%rsi,%rax,4), %xmm4
	movups	(%rdx,%rax,4), %xmm5
	movups	16(%rdx,%rax,4), %xmm6
	mulps	%xmm2, %xmm5
	mulps	%xmm2, %xmm6
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	mulps	%xmm1, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm3, (%rdi,%rax,4)
	movups	%xmm4, 16(%rdi,%rax,4)
.L24:
	movl	%ecx, %eax
	cmpq	%r8, %rbx
	jne	 .L14
	jmp	 .L6
.L18:
	xorl	%eax, %eax
.L20:
	testb	$1, %r9b
	je	 .L25
	movups	(%rsi,%rax,4), %xmm3
	movups	16(%rsi,%rax,4), %xmm4
	movups	(%rdx,%rax,4), %xmm5
	movups	16(%rdx,%rax,4), %xmm6
	mulps	%xmm2, %xmm5
	mulps	%xmm2, %xmm6
	mulps	%xmm1, %xmm3
	addps	%xmm5, %xmm3
	mulps	%xmm1, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm3, (%rdi,%rax,4)
	movups	%xmm4, 16(%rdi,%rax,4)
.L25:
	movl	%ecx, %eax
	cmpq	%r8, %rbx
	je	 .L6
.L13:
	movq	%rbx, %r9
	notq	%r9
	testb	$1, %r8b
	je	 .L26
	movss	(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rbx,4)
	orq	$1, %rbx
.L26:
	movl	%ecx, %eax
	addq	%r8, %r9
	je	 .L6
	nopl	(%rax,%rax)
.L27:
	movss	(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rbx,4)
	movss	4(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	4(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 4(%rdi,%rbx,4)
	addq	$2, %rbx
	cmpq	%rbx, %r8
	jne	 .L27
.L11:
	movl	%ecx, %eax
.L6:
	leal	7(%rcx), %ebx
	testl	%ecx, %ecx
	cmovnsl	%ecx, %ebx
	andl	$-8, %ebx
	cmpl	%ebx, %eax
	jge	 .L28
	movslq	%eax, %r9
	movslq	%ebx, %r8
	leaq	8(%r9), %rax
	cmpq	%rax, %r8
	movq	%rax, %r10
	cmovgq	%r8, %r10
	movq	%r9, %rbx
	notq	%rbx
	addq	%rbx, %r10
	cmpq	$24, %r10
	jae	 .L29
.L34:
	movq	%r9, %rax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L30:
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
	jl	 .L30
.L28:
	cmpl	%ecx, %eax
	jge	 .L0
	movslq	%eax, %r9
	movslq	%ecx, %r10
	movq	%r10, %r8
	subq	%r9, %r8
	cmpq	$8, %r8
	jae	 .L31
.L36:
	movq	%r9, %rbx
.L38:
	subl	%ebx, %ecx
	movq	%rbx, %rax
	notq	%rax
	testb	$1, %cl
	je	 .L32
	movss	(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rbx,4)
	addq	$1, %rbx
.L32:
	addq	%r10, %rax
	je	 .L0
.L33:
	movss	(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdi,%rbx,4)
	movss	4(%rdx,%rbx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	4(%rsi,%rbx,4), %xmm2
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, 4(%rdi,%rbx,4)
	addq	$2, %rbx
	cmpq	%rbx, %r10
	jne	 .L33
	jmp	 .L0
.L29:
	leaq	(%rdi,%r9,4), %r11
	cmpq	%rax, %r8
	cmovgq	%r8, %rax
	addq	%rbx, %rax
	movabsq	$4611686018427387896, %rbx
	andq	%rax, %rbx
	addq	%r9, %rbx
	leaq	(%rdi,%rbx,4), %rax
	addq	$32, %rax
	leaq	(%rsi,%r9,4), %r14
	leaq	(%rsi,%rbx,4), %r15
	addq	$32, %r15
	leaq	(%rdx,%r9,4), %r12
	leaq	(%rdx,%rbx,4), %rbx
	addq	$32, %rbx
	cmpq	%r15, %r11
	setb	%bpl
	cmpq	%rax, %r14
	setb	%r14b
	cmpq	%rbx, %r11
	setb	%bl
	cmpq	%rax, %r12
	setb	%al
	testb	%r14b, %bpl
	jne	 .L34
	andb	%al, %bl
	jne	 .L34
	shrq	$3, %r10
	addq	$1, %r10
	movabsq	$4611686018427387902, %r11
	addq	$-2, %r11
	andq	%r10, %r11
	leaq	(%r9,%r11,8), %rax
	movaps	%xmm0, -32(%rsp)
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm7, -48(%rsp)
	shufps	$0, %xmm7, %xmm7
	movaps	%xmm7, -16(%rsp)
	shlq	$2, %r9
	leaq	124(%rdx), %r14
	leaq	124(%rsi), %rbx
	movq	%r11, %r15
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L35:
	movss	-28(%rbx,%r9), %xmm1
	movss	-60(%rbx,%r9), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%rbx,%r9), %xmm1
	movss	-124(%rbx,%r9), %xmm9
	unpcklps	%xmm1, %xmm9
	movlhps	%xmm2, %xmm9
	movss	-120(%rbx,%r9), %xmm14
	movss	-116(%rbx,%r9), %xmm13
	movss	-112(%rbx,%r9), %xmm12
	movss	-28(%r14,%r9), %xmm1
	movss	-60(%r14,%r9), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%r14,%r9), %xmm1
	movss	-124(%r14,%r9), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	movss	-120(%r14,%r9), %xmm4
	movss	-116(%r14,%r9), %xmm2
	movss	-112(%r14,%r9), %xmm1
	mulps	%xmm0, %xmm3
	movaps	-16(%rsp), %xmm6
	mulps	%xmm6, %xmm9
	addps	%xmm3, %xmm9
	movss	-24(%rbx,%r9), %xmm3
	movss	-56(%rbx,%r9), %xmm5
	unpcklps	%xmm3, %xmm5
	movss	-88(%rbx,%r9), %xmm3
	unpcklps	%xmm3, %xmm14
	movlhps	%xmm5, %xmm14
	movss	-24(%r14,%r9), %xmm3
	movss	-56(%r14,%r9), %xmm5
	unpcklps	%xmm3, %xmm5
	movss	-88(%r14,%r9), %xmm3
	unpcklps	%xmm3, %xmm4
	movlhps	%xmm5, %xmm4
	mulps	%xmm0, %xmm4
	mulps	%xmm6, %xmm14
	addps	%xmm4, %xmm14
	movss	-20(%rbx,%r9), %xmm3
	movss	-52(%rbx,%r9), %xmm4
	unpcklps	%xmm3, %xmm4
	movss	-84(%rbx,%r9), %xmm3
	unpcklps	%xmm3, %xmm13
	movlhps	%xmm4, %xmm13
	movss	-20(%r14,%r9), %xmm3
	movss	-52(%r14,%r9), %xmm4
	unpcklps	%xmm3, %xmm4
	movss	-84(%r14,%r9), %xmm3
	unpcklps	%xmm3, %xmm2
	movlhps	%xmm4, %xmm2
	mulps	%xmm0, %xmm2
	mulps	%xmm6, %xmm13
	addps	%xmm2, %xmm13
	movss	-16(%rbx,%r9), %xmm2
	movss	-48(%rbx,%r9), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-80(%rbx,%r9), %xmm2
	unpcklps	%xmm2, %xmm12
	movlhps	%xmm3, %xmm12
	movss	-16(%r14,%r9), %xmm2
	movss	-48(%r14,%r9), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	-80(%r14,%r9), %xmm2
	unpcklps	%xmm2, %xmm1
	movlhps	%xmm3, %xmm1
	mulps	%xmm0, %xmm1
	mulps	%xmm6, %xmm12
	addps	%xmm1, %xmm12
	movss	-12(%rbx,%r9), %xmm1
	movss	-44(%rbx,%r9), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%rbx,%r9), %xmm1
	movss	-108(%rbx,%r9), %xmm10
	unpcklps	%xmm1, %xmm10
	movlhps	%xmm2, %xmm10
	movss	-12(%r14,%r9), %xmm1
	movss	-44(%r14,%r9), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-76(%r14,%r9), %xmm1
	movss	-108(%r14,%r9), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	mulps	%xmm0, %xmm3
	mulps	%xmm6, %xmm10
	addps	%xmm3, %xmm10
	movss	-8(%rbx,%r9), %xmm1
	movss	-40(%rbx,%r9), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%rbx,%r9), %xmm1
	movss	-104(%rbx,%r9), %xmm3
	unpcklps	%xmm1, %xmm3
	movlhps	%xmm2, %xmm3
	movss	-8(%r14,%r9), %xmm1
	movss	-40(%r14,%r9), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-72(%r14,%r9), %xmm1
	movss	-104(%r14,%r9), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	mulps	%xmm0, %xmm4
	mulps	%xmm6, %xmm3
	addps	%xmm4, %xmm3
	movss	-4(%rbx,%r9), %xmm1
	movss	-36(%rbx,%r9), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-68(%rbx,%r9), %xmm4
	movss	-100(%rbx,%r9), %xmm1
	unpcklps	%xmm4, %xmm1
	movlhps	%xmm2, %xmm1
	movss	-4(%r14,%r9), %xmm2
	movss	-36(%r14,%r9), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	-68(%r14,%r9), %xmm2
	movss	-100(%r14,%r9), %xmm5
	unpcklps	%xmm2, %xmm5
	movlhps	%xmm4, %xmm5
	mulps	%xmm0, %xmm5
	mulps	%xmm6, %xmm1
	addps	%xmm5, %xmm1
	movss	(%rbx,%r9), %xmm2
	movss	-32(%rbx,%r9), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	-64(%rbx,%r9), %xmm2
	movss	-96(%rbx,%r9), %xmm5
	unpcklps	%xmm2, %xmm5
	movlhps	%xmm4, %xmm5
	movss	(%r14,%r9), %xmm2
	movss	-32(%r14,%r9), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	-64(%r14,%r9), %xmm2
	movss	-96(%r14,%r9), %xmm7
	unpcklps	%xmm2, %xmm7
	movlhps	%xmm4, %xmm7
	mulps	%xmm0, %xmm7
	mulps	%xmm6, %xmm5
	addps	%xmm7, %xmm5
	movaps	%xmm12, %xmm2
	movlhps	%xmm13, %xmm2
	movaps	%xmm9, %xmm7
	unpcklps	%xmm14, %xmm7
	shufps	$36, %xmm2, %xmm7
	movaps	%xmm5, %xmm4
	movlhps	%xmm1, %xmm4
	movaps	%xmm10, %xmm2
	unpcklps	%xmm3, %xmm2
	shufps	$36, %xmm4, %xmm2
	movaps	%xmm13, %xmm6
	unpcklps	%xmm12, %xmm6
	movaps	%xmm14, %xmm4
	shufps	$17, %xmm9, %xmm4
	shufps	$226, %xmm6, %xmm4
	movaps	%xmm1, %xmm6
	unpcklps	%xmm5, %xmm6
	movaps	%xmm3, %xmm8
	shufps	$17, %xmm10, %xmm8
	shufps	$226, %xmm6, %xmm8
	movaps	%xmm12, %xmm6
	unpckhpd	%xmm13, %xmm6
	movaps	%xmm9, %xmm11
	unpckhps	%xmm14, %xmm11
	shufps	$36, %xmm6, %xmm11
	movaps	%xmm5, %xmm6
	unpckhpd	%xmm1, %xmm6
	movaps	%xmm10, %xmm15
	unpckhps	%xmm3, %xmm15
	shufps	$36, %xmm6, %xmm15
	unpckhps	%xmm12, %xmm13
	shufps	$51, %xmm9, %xmm14
	shufps	$226, %xmm13, %xmm14
	unpckhps	%xmm5, %xmm1
	shufps	$51, %xmm10, %xmm3
	shufps	$226, %xmm1, %xmm3
	movups	%xmm3, 112(%rdi,%r9)
	movups	%xmm14, 96(%rdi,%r9)
	movups	%xmm15, 80(%rdi,%r9)
	movups	%xmm11, 64(%rdi,%r9)
	movups	%xmm8, 48(%rdi,%r9)
	movups	%xmm4, 32(%rdi,%r9)
	movups	%xmm2, 16(%rdi,%r9)
	movups	%xmm7, (%rdi,%r9)
	subq	$-128, %r9
	addq	$-4, %r15
	jne	 .L35
	cmpq	%r11, %r10
	movaps	-32(%rsp), %xmm0
	movaps	-48(%rsp), %xmm7
	jne	 .L30
	jmp	 .L28
.L31:
	leaq	(%rdi,%r9,4), %rax
	leaq	(%rdi,%r10,4), %rbp
	leaq	(%rsi,%r9,4), %r11
	leaq	(%rsi,%r10,4), %rbx
	leaq	(%rdx,%r9,4), %r14
	leaq	(%rdx,%r10,4), %r15
	cmpq	%rbx, %rax
	setb	%r12b
	cmpq	%rbp, %r11
	setb	%bl
	cmpq	%r15, %rax
	setb	%al
	cmpq	%rbp, %r14
	setb	%r11b
	testb	%bl, %r12b
	jne	 .L36
	andb	%r11b, %al
	jne	 .L36
	movq	%r8, %r11
	andq	$-8, %r11
	leaq	(%r11,%r9), %rbx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movaps	%xmm7, %xmm2
	shufps	$0, %xmm7, %xmm2
	leaq	(%rsi,%r9,4), %r14
	addq	$16, %r14
	leaq	(%rdx,%r9,4), %r15
	addq	$16, %r15
	leaq	(%rdi,%r9,4), %r9
	addq	$16, %r9
	xorl	%eax, %eax
	nopl	(%rax)
.L37:
	movups	-16(%r14,%rax,4), %xmm3
	movups	(%r14,%rax,4), %xmm4
	movups	-16(%r15,%rax,4), %xmm5
	movups	(%r15,%rax,4), %xmm6
	mulps	%xmm1, %xmm5
	mulps	%xmm1, %xmm6
	mulps	%xmm2, %xmm3
	addps	%xmm5, %xmm3
	mulps	%xmm2, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm3, -16(%r9,%rax,4)
	movups	%xmm4, (%r9,%rax,4)
	addq	$8, %rax
	cmpq	%rax, %r11
	jne	 .L37
	cmpq	%r11, %r8
	jne	 .L38
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq