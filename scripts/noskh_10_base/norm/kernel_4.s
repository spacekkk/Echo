norm:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %ecx
	xorps	%xmm0, %xmm0
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
.L2:
	movss	(%rdi,%rax,4), %xmm1
	addss	4(%rdi,%rax,4), %xmm1
	addss	8(%rdi,%rax,4), %xmm1
	addss	12(%rdi,%rax,4), %xmm1
	addss	16(%rdi,%rax,4), %xmm1
	addss	20(%rdi,%rax,4), %xmm1
	addss	24(%rdi,%rax,4), %xmm1
	addss	28(%rdi,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$8, %rax
	cmpq	%rcx, %rax
	jb	 .L2
	jmp	 .L3
.L1:
	xorl	%eax, %eax
	xorps	%xmm0, %xmm0
.L3:
	leal	7(%rsi), %edx
	testl	%esi, %esi
	cmovnsl	%esi, %edx
	andl	$-8, %edx
	movl	%esi, %ecx
	subl	%edx, %ecx
	testl	%ecx, %ecx
	jle	 .L4
	addl	%eax, %ecx
	movl	%eax, %eax
	movslq	%ecx, %rcx
	nopl	(%rax)
.L5:
	addss	(%rdi,%rax,4), %xmm0
	addq	$1, %rax
	cmpq	%rcx, %rax
	jl	 .L5
.L4:
	xorps	%xmm1, %xmm1
	ucomiss	%xmm0, %xmm1
	jae	 .L0
	xorl	%eax, %eax
	cmpl	$4, %esi
	jl	 .L6
	movl	%esi, %r10d
	andl	$-4, %r10d
	cmpq	$5, %r10
	movl	$4, %r9d
	cmovaeq	%r10, %r9
	addq	$-1, %r9
	cmpq	$12, %r9
	jae	 .L7
	xorl	%eax, %eax
	jmp	 .L8
.L7:
	shrq	$2, %r9
	addq	$1, %r9
	movq	%r9, %r8
	andq	$-4, %r8
	leaq	(,%r8,4), %rax
	movaps	%xmm0, %xmm8
	shufps	$0, %xmm0, %xmm8
	movq	%r8, %rdx
	movq	%rdi, %rcx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L9:
	movss	48(%rcx), %xmm2
	movss	32(%rcx), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	16(%rcx), %xmm4
	movss	(%rcx), %xmm2
	unpcklps	%xmm4, %xmm2
	movlhps	%xmm3, %xmm2
	movss	4(%rcx), %xmm7
	movss	8(%rcx), %xmm5
	movss	12(%rcx), %xmm4
	divps	%xmm8, %xmm2
	movss	52(%rcx), %xmm6
	movss	36(%rcx), %xmm1
	unpcklps	%xmm6, %xmm1
	movss	20(%rcx), %xmm6
	unpcklps	%xmm6, %xmm7
	movlhps	%xmm1, %xmm7
	divps	%xmm8, %xmm7
	movss	56(%rcx), %xmm6
	movss	40(%rcx), %xmm1
	unpcklps	%xmm6, %xmm1
	movss	24(%rcx), %xmm6
	unpcklps	%xmm6, %xmm5
	movlhps	%xmm1, %xmm5
	divps	%xmm8, %xmm5
	movss	60(%rcx), %xmm6
	movss	44(%rcx), %xmm1
	unpcklps	%xmm6, %xmm1
	movss	28(%rcx), %xmm6
	unpcklps	%xmm6, %xmm4
	movlhps	%xmm1, %xmm4
	divps	%xmm8, %xmm4
	movaps	%xmm5, %xmm6
	unpcklps	%xmm4, %xmm6
	movaps	%xmm7, %xmm9
	shufps	$17, %xmm2, %xmm9
	shufps	$226, %xmm6, %xmm9
	movaps	%xmm4, %xmm6
	movlhps	%xmm5, %xmm6
	movaps	%xmm2, %xmm1
	unpcklps	%xmm7, %xmm1
	shufps	$36, %xmm6, %xmm1
	movaps	%xmm5, %xmm6
	unpckhps	%xmm4, %xmm6
	movaps	%xmm7, %xmm3
	shufps	$51, %xmm2, %xmm3
	shufps	$226, %xmm6, %xmm3
	unpckhpd	%xmm5, %xmm4
	unpckhps	%xmm7, %xmm2
	shufps	$36, %xmm4, %xmm2
	movups	%xmm2, 32(%rcx)
	movups	%xmm3, 48(%rcx)
	movups	%xmm1, (%rcx)
	movups	%xmm9, 16(%rcx)
	addq	$64, %rcx
	addq	$-4, %rdx
	jne	 .L9
	cmpq	%r8, %r9
	je	 .L6
nopw	%cs:(%rax,%rax)
.L8:
	movss	(%rdi,%rax,4), %xmm1
	movss	4(%rdi,%rax,4), %xmm2
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	divss	%xmm0, %xmm2
	movss	%xmm2, 4(%rdi,%rax,4)
	movss	8(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 8(%rdi,%rax,4)
	movss	12(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%r10, %rax
	jb	 .L8
.L6:
	leal	3(%rsi), %ecx
	testl	%esi, %esi
	cmovnsl	%esi, %ecx
	andl	$-4, %ecx
	subl	%ecx, %esi
	testl	%esi, %esi
	jle	 .L0
	addl	%eax, %esi
	movl	%eax, %eax
	movslq	%esi, %r11
	leaq	1(%rax), %r10
	cmpq	%r11, %r10
	cmovleq	%r11, %r10
	subq	%rax, %r10
	cmpq	$4, %r10
	jb	 .L10
	movq	%r10, %r8
	andq	$-4, %r8
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-4(%r8), %rcx
	movq	%rcx, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L11
	movabsq	$9223372036854775804, %rdx
	orq	$2, %rdx
	andq	%r9, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$16, %rcx
	xorl	%esi, %esi
	nopl	(%rax,%rax)
.L12:
	movups	-16(%rcx,%rsi,4), %xmm2
	movups	(%rcx,%rsi,4), %xmm3
	divps	%xmm1, %xmm2
	movups	%xmm2, -16(%rcx,%rsi,4)
	divps	%xmm1, %xmm3
	movups	%xmm3, (%rcx,%rsi,4)
	addq	$8, %rsi
	addq	$-2, %rdx
	jne	 .L12
	testb	$1, %r9b
	je	 .L13
.L14:
	addq	%rax, %rsi
	movups	(%rdi,%rsi,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rdi,%rsi,4)
.L13:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
	nop
.L10:
	movss	(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%r11, %rax
	jl	 .L10
.L0:
	retq
.L11:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L14
	jmp	 .L13