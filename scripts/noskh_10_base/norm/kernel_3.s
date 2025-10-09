norm:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %ecx
	xorps	%xmm0, %xmm0
	xorl	%ebx, %ebx
	nopl	(%rax)
.L2:
	addss	(%rdi,%rbx,4), %xmm0
	addss	4(%rdi,%rbx,4), %xmm0
	addss	8(%rdi,%rbx,4), %xmm0
	addss	12(%rdi,%rbx,4), %xmm0
	addss	16(%rdi,%rbx,4), %xmm0
	addss	20(%rdi,%rbx,4), %xmm0
	addss	24(%rdi,%rbx,4), %xmm0
	addss	28(%rdi,%rbx,4), %xmm0
	addq	$8, %rbx
	cmpq	%rcx, %rbx
	jb	 .L2
	cmpl	%edx, %eax
	jl	 .L3
	jmp	 .L4
.L1:
	xorps	%xmm0, %xmm0
	cmpl	%edx, %eax
	jge	 .L4
.L3:
	cltq
	movslq	%edx, %rbx
	movq	%rax, %r8
	notq	%r8
	addq	%rbx, %r8
	movq	%rbx, %rcx
	andq	$7, %rcx
	je	 .L5
	nopl	(%rax)
.L6:
	addss	(%rdi,%rax,4), %xmm0
	addq	$1, %rax
	addq	$-1, %rcx
	jne	 .L6
.L5:
	cmpq	$7, %r8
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
	cmpq	%rax, %rbx
	jne	 .L7
.L4:
	cmpl	$4, %edx
	jg	 .L8
	testl	%edx, %edx
	jle	 .L0
	movss	(%rdi), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rsi)
	cmpl	$1, %edx
	je	 .L0
	movss	4(%rdi), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 4(%rsi)
	cmpl	$2, %edx
	je	 .L0
	movss	8(%rdi), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 8(%rsi)
	cmpl	$3, %edx
	je	 .L0
	movss	12(%rdi), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 12(%rsi)
	jmp	 .L0
.L8:
	movl	%edx, %r8d
	andl	$-4, %r8d
	je	 .L9
	movl	%r8d, %r11d
	leaq	-1(%r11), %r9
	cmpq	$12, %r9
	jae	 .L10
	xorl	%eax, %eax
	jmp	 .L11
.L10:
	shrq	$2, %r9
	addq	$1, %r9
	movq	%r9, %r10
	andq	$-4, %r10
	leaq	(,%r10,4), %rax
	movaps	%xmm0, %xmm8
	shufps	$0, %xmm0, %xmm8
	xorl	%ecx, %ecx
	movq	%r10, %rbx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L12:
	movss	48(%rdi,%rcx), %xmm2
	movss	32(%rdi,%rcx), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	16(%rdi,%rcx), %xmm4
	movss	(%rdi,%rcx), %xmm9
	unpcklps	%xmm4, %xmm9
	movlhps	%xmm3, %xmm9
	movss	4(%rdi,%rcx), %xmm3
	movss	8(%rdi,%rcx), %xmm4
	movss	12(%rdi,%rcx), %xmm5
	divps	%xmm8, %xmm9
	movss	52(%rdi,%rcx), %xmm6
	movss	36(%rdi,%rcx), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	20(%rdi,%rcx), %xmm6
	unpcklps	%xmm6, %xmm3
	movlhps	%xmm7, %xmm3
	divps	%xmm8, %xmm3
	movss	56(%rdi,%rcx), %xmm6
	movss	40(%rdi,%rcx), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	24(%rdi,%rcx), %xmm6
	unpcklps	%xmm6, %xmm4
	movlhps	%xmm7, %xmm4
	divps	%xmm8, %xmm4
	movss	60(%rdi,%rcx), %xmm6
	movss	44(%rdi,%rcx), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	28(%rdi,%rcx), %xmm6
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
	movups	%xmm3, 48(%rsi,%rcx)
	movups	%xmm2, 32(%rsi,%rcx)
	movups	%xmm1, 16(%rsi,%rcx)
	movups	%xmm7, (%rsi,%rcx)
	addq	$64, %rcx
	addq	$-4, %rbx
	jne	 .L12
	cmpq	%r10, %r9
	je	 .L9
	nopl	(%rax)
.L11:
	movss	(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rax,4)
	movss	4(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 4(%rsi,%rax,4)
	movss	8(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 8(%rsi,%rax,4)
	movss	12(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 12(%rsi,%rax,4)
	addq	$4, %rax
	cmpq	%r11, %rax
	jb	 .L11
.L9:
	cmpl	%edx, %r8d
	jge	 .L0
	movslq	%r8d, %rax
	movslq	%edx, %r11
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$4, %r10
	jb	 .L13
	movq	%r10, %r8
	andq	$-4, %r8
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-4(%r8), %rcx
	movq	%rcx, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L14
	movabsq	$9223372036854775804, %rdx
	orq	$2, %rdx
	andq	%r9, %rdx
	leaq	(%rsi,%rax,4), %r14
	addq	$16, %r14
	leaq	(%rdi,%rax,4), %rcx
	addq	$16, %rcx
	xorl	%ebx, %ebx
	nop
.L15:
	movups	-16(%rcx,%rbx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, -16(%r14,%rbx,4)
	movups	(%rcx,%rbx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%r14,%rbx,4)
	addq	$8, %rbx
	addq	$-2, %rdx
	jne	 .L15
	testb	$1, %r9b
	je	 .L16
.L17:
	addq	%rax, %rbx
	movups	(%rdi,%rbx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rsi,%rbx,4)
.L16:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
.L13:
	movss	(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L13
.L0:
	popq	%rbx
	popq	%r14
	retq
.L14:
	xorl	%ebx, %ebx
	testb	$1, %r9b
	jne	 .L17
	jmp	 .L16