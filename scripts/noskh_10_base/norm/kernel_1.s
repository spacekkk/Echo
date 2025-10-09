norm:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %eax
	andl	$-8, %eax
	xorps	%xmm0, %xmm0
	xorl	%ecx, %ecx
	nopw	(%rax,%rax)
.L2:
	movss	(%rdi,%rcx,4), %xmm1
	addss	4(%rdi,%rcx,4), %xmm1
	addss	8(%rdi,%rcx,4), %xmm1
	addss	12(%rdi,%rcx,4), %xmm1
	addss	16(%rdi,%rcx,4), %xmm1
	addss	20(%rdi,%rcx,4), %xmm1
	addss	24(%rdi,%rcx,4), %xmm1
	addss	28(%rdi,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$8, %rcx
	cmpq	%rax, %rcx
	jb	 .L2
	cmpl	%edx, %ecx
	jl	 .L3
	jmp	 .L4
.L1:
	xorl	%ecx, %ecx
	xorps	%xmm0, %xmm0
	cmpl	%edx, %ecx
	jge	 .L4
.L3:
	movl	%ecx, %eax
	movl	%edx, %r8d
	movl	%edx, %r9d
	subl	%ecx, %r9d
	movq	%rax, %rcx
	notq	%rcx
	addq	%r8, %rcx
	andq	$7, %r9
	je	 .L5
	nopl	(%rax,%rax)
.L6:
	addss	(%rdi,%rax,4), %xmm0
	addq	$1, %rax
	addq	$-1, %r9
	jne	 .L6
.L5:
	cmpq	$7, %rcx
	jb	 .L4
nopw	%cs:(%rax,%rax)
	nop
.L7:
	addss	(%rdi,%rax,4), %xmm0
	addss	4(%rdi,%rax,4), %xmm0
	addss	8(%rdi,%rax,4), %xmm0
	addss	12(%rdi,%rax,4), %xmm0
	addss	16(%rdi,%rax,4), %xmm0
	addss	20(%rdi,%rax,4), %xmm0
	addss	24(%rdi,%rax,4), %xmm0
	addss	28(%rdi,%rax,4), %xmm0
	addq	$8, %rax
	cmpq	%rax, %r8
	jne	 .L7
.L4:
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jne	 .L8
	jnp	 .L0
.L8:
	xorl	%ecx, %ecx
	cmpl	$4, %edx
	jl	 .L9
	movl	%edx, %r10d
	andl	$-4, %r10d
	cmpq	$5, %r10
	movl	$4, %eax
	movl	$4, %r8d
	cmovaeq	%r10, %r8
	addq	$-1, %r8
	cmpq	$12, %r8
	jb	 .L10
	cmpq	$5, %r10
	cmovaeq	%r10, %rax
	leaq	(%rdi,%rax,4), %rcx
	cmpq	%rsi, %rcx
	jbe	 .L11
	leaq	(%rsi,%rax,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L11
.L10:
	xorl	%ecx, %ecx
	nopl	(%rax)
.L12:
	movss	(%rdi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rcx,4)
	movss	4(%rdi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 4(%rsi,%rcx,4)
	movss	8(%rdi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 8(%rsi,%rcx,4)
	movss	12(%rdi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 12(%rsi,%rcx,4)
	addq	$4, %rcx
	cmpq	%r10, %rcx
	jb	 .L12
.L9:
	cmpl	%edx, %ecx
	jge	 .L0
	movl	%ecx, %eax
	movl	%edx, %r11d
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$4, %r10
	jb	 .L13
	leaq	(%rsi,%rax,4), %rcx
	leaq	(%rdi,%r11,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L14
	leaq	(%rsi,%r11,4), %rcx
	leaq	(%rdi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jb	 .L13
.L14:
	movq	%r10, %r8
	andq	$-4, %r8
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-4(%r8), %rcx
	movq	%rcx, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L15
	movabsq	$9223372036854775804, %rcx
	orq	$2, %rcx
	andq	%r9, %rcx
	leaq	(%rsi,%rax,4), %r14
	addq	$16, %r14
	leaq	(%rdi,%rax,4), %rbx
	addq	$16, %rbx
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L16:
	movups	-16(%rbx,%rdx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, -16(%r14,%rdx,4)
	movups	(%rbx,%rdx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%r14,%rdx,4)
	addq	$8, %rdx
	addq	$-2, %rcx
	jne	 .L16
	jmp	 .L17
.L11:
	shrq	$2, %r8
	addq	$1, %r8
	movq	%r8, %r9
	andq	$-4, %r9
	leaq	(,%r9,4), %rcx
	movaps	%xmm0, %xmm8
	shufps	$0, %xmm0, %xmm8
	xorl	%eax, %eax
	movq	%r9, %r11
	nop
.L18:
	movss	48(%rdi,%rax), %xmm2
	movss	32(%rdi,%rax), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	16(%rdi,%rax), %xmm4
	movss	(%rdi,%rax), %xmm9
	unpcklps	%xmm4, %xmm9
	movlhps	%xmm3, %xmm9
	movss	4(%rdi,%rax), %xmm3
	movss	8(%rdi,%rax), %xmm4
	movss	12(%rdi,%rax), %xmm5
	divps	%xmm8, %xmm9
	movss	52(%rdi,%rax), %xmm6
	movss	36(%rdi,%rax), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	20(%rdi,%rax), %xmm6
	unpcklps	%xmm6, %xmm3
	movlhps	%xmm7, %xmm3
	divps	%xmm8, %xmm3
	movss	56(%rdi,%rax), %xmm6
	movss	40(%rdi,%rax), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	24(%rdi,%rax), %xmm6
	unpcklps	%xmm6, %xmm4
	movlhps	%xmm7, %xmm4
	divps	%xmm8, %xmm4
	movss	60(%rdi,%rax), %xmm6
	movss	44(%rdi,%rax), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	28(%rdi,%rax), %xmm6
	unpcklps	%xmm6, %xmm5
	movlhps	%xmm7, %xmm5
	divps	%xmm8, %xmm5
	movaps	%xmm5, %xmm6
	movlhps	%xmm4, %xmm6
	movaps	%xmm9, %xmm7
	unpcklps	%xmm3, %xmm7
	shufps	$36, %xmm6, %xmm7
	movaps	%xmm4, %xmm6
	unpcklps	%xmm5, %xmm6
	movaps	%xmm3, %xmm1
	shufps	$17, %xmm9, %xmm1
	shufps	$226, %xmm6, %xmm1
	movaps	%xmm5, %xmm6
	unpckhpd	%xmm4, %xmm6
	movaps	%xmm9, %xmm2
	unpckhps	%xmm3, %xmm2
	shufps	$36, %xmm6, %xmm2
	unpckhps	%xmm5, %xmm4
	shufps	$51, %xmm9, %xmm3
	shufps	$226, %xmm4, %xmm3
	movups	%xmm3, 48(%rsi,%rax)
	movups	%xmm2, 32(%rsi,%rax)
	movups	%xmm1, 16(%rsi,%rax)
	movups	%xmm7, (%rsi,%rax)
	addq	$64, %rax
	addq	$-4, %r11
	jne	 .L18
	cmpq	%r9, %r8
	jne	 .L12
	jmp	 .L9
.L15:
	xorl	%edx, %edx
.L17:
	testb	$1, %r9b
	je	 .L19
	addq	%rax, %rdx
	movups	(%rdi,%rdx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rsi,%rdx,4)
.L19:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
.L13:
	movl	%r11d, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	testb	$1, %dl
	je	 .L20
	movss	(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rax,4)
	addq	$1, %rax
.L20:
	addq	%r11, %rcx
	je	 .L0
	nopl	(%rax,%rax)
.L21:
	movss	(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rax,4)
	movss	4(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 4(%rsi,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %r11
	jne	 .L21
.L0:
	popq	%rbx
	popq	%r14
	retq