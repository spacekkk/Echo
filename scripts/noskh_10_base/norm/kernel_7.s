norm:
	.cfi_startproc
	pushq	%rbx
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r9
	movq	%rdx, %rax
	xorps	%xmm1, %xmm1
	andq	$-8, %rax
	je	 .L1
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L2:
	movss	(%rdi,%rcx,4), %xmm0
	addss	4(%rdi,%rcx,4), %xmm0
	addss	8(%rdi,%rcx,4), %xmm0
	addss	12(%rdi,%rcx,4), %xmm0
	addss	16(%rdi,%rcx,4), %xmm0
	addss	20(%rdi,%rcx,4), %xmm0
	addss	24(%rdi,%rcx,4), %xmm0
	addss	28(%rdi,%rcx,4), %xmm0
	addss	%xmm0, %xmm1
	addq	$8, %rcx
	cmpq	%rax, %rcx
	jb	 .L2
.L1:
	cmpq	%r9, %rax
	jae	 .L3
	movq	%rax, %rcx
	notq	%rcx
	addq	%r9, %rcx
	movq	%r9, %rdx
	andq	$7, %rdx
	je	 .L4
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	addss	(%rdi,%rax,4), %xmm1
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L5
.L4:
	cmpq	$7, %rcx
	jb	 .L3
nopw	%cs:(%rax,%rax)
	nop
.L6:
	addss	(%rdi,%rax,4), %xmm1
	addss	4(%rdi,%rax,4), %xmm1
	addss	8(%rdi,%rax,4), %xmm1
	addss	12(%rdi,%rax,4), %xmm1
	addss	16(%rdi,%rax,4), %xmm1
	addss	20(%rdi,%rax,4), %xmm1
	addss	24(%rdi,%rax,4), %xmm1
	addss	28(%rdi,%rax,4), %xmm1
	addq	$8, %rax
	cmpq	%r9, %rax
	jb	 .L6
.L3:
	xorps	%xmm0, %xmm0
	ucomiss	%xmm0, %xmm1
	jne	 .L7
	jnp	 .L0
.L7:
	movss	, %xmm0 <norm+0xee>
	divss	%xmm1, %xmm0
	movq	%r9, %rcx
	andq	$-4, %rcx
	je	 .L8
	leaq	-1(%rcx), %r8
	cmpq	$12, %r8
	jae	 .L9
.L15:
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L10:
	movss	(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rdx,4)
	movss	4(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 4(%rsi,%rdx,4)
	movss	8(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 8(%rsi,%rdx,4)
	movss	12(%rdi,%rdx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 12(%rsi,%rdx,4)
	addq	$4, %rdx
	cmpq	%rcx, %rdx
	jb	 .L10
.L8:
	cmpq	%r9, %rcx
	jae	 .L0
	movq	%rcx, %rax
	notq	%rax
	addq	%r9, %rax
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L11
	nop
.L12:
	movss	(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rcx,4)
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L12
.L11:
	cmpq	$3, %rax
	jb	 .L0
	nop
.L13:
	movss	(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, (%rsi,%rcx,4)
	movss	4(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 4(%rsi,%rcx,4)
	movss	8(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 8(%rsi,%rcx,4)
	movss	12(%rdi,%rcx,4), %xmm1
	mulss	%xmm0, %xmm1
	movss	%xmm1, 12(%rsi,%rcx,4)
	addq	$4, %rcx
	cmpq	%r9, %rcx
	jb	 .L13
.L0:
	popq	%rbx
	retq
.L9:
	shrq	$2, %r8
	leaq	8(%rsi), %r11
	movl	$16, %edx
	movq	%r8, %rax
	mulq	%rdx
	seto	%r10b
	leaq	(%rsi,%rax), %rbx
	addq	$8, %rbx
	xorl	%edx, %edx
	cmpq	%r11, %rbx
	jb	 .L10
	testb	%r10b, %r10b
	jne	 .L10
	leaq	12(%rsi), %r11
	leaq	(%rsi,%rax), %rbx
	addq	$12, %rbx
	cmpq	%r11, %rbx
	jb	 .L10
	testb	%r10b, %r10b
	jne	 .L10
	leaq	4(%rsi), %r11
	leaq	(%rsi,%rax), %rbx
	addq	$4, %rbx
	cmpq	%r11, %rbx
	jb	 .L10
	testb	%r10b, %r10b
	jne	 .L10
	addq	%rsi, %rax
	cmpq	%rsi, %rax
	jb	 .L10
	testb	%r10b, %r10b
	jne	 .L10
	leaq	(,%r9,4), %rax
	andq	$-16, %rax
	leaq	(%rdi,%rax), %rdx
	cmpq	%rsi, %rdx
	jbe	 .L14
	addq	%rsi, %rax
	cmpq	%rdi, %rax
	ja	 .L15
.L14:
	addq	$1, %r8
	movq	%r8, %r10
	andq	$-4, %r10
	leaq	(,%r10,4), %rdx
	movaps	%xmm0, %xmm8
	shufps	$0, %xmm0, %xmm8
	xorl	%eax, %eax
	movq	%r10, %r11
	nop
.L16:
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
	mulps	%xmm8, %xmm9
	movss	52(%rdi,%rax), %xmm6
	movss	36(%rdi,%rax), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	20(%rdi,%rax), %xmm6
	unpcklps	%xmm6, %xmm3
	movlhps	%xmm7, %xmm3
	mulps	%xmm8, %xmm3
	movss	56(%rdi,%rax), %xmm6
	movss	40(%rdi,%rax), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	24(%rdi,%rax), %xmm6
	unpcklps	%xmm6, %xmm4
	movlhps	%xmm7, %xmm4
	mulps	%xmm8, %xmm4
	movss	60(%rdi,%rax), %xmm6
	movss	44(%rdi,%rax), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	28(%rdi,%rax), %xmm6
	unpcklps	%xmm6, %xmm5
	movlhps	%xmm7, %xmm5
	mulps	%xmm8, %xmm5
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
	jne	 .L16
	cmpq	%r10, %r8
	jne	 .L10
	jmp	 .L8