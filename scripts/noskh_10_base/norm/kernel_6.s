norm:
	.cfi_startproc
	pushq	%rbx
	testq	%rsi, %rsi
	je	 .L0
	xorps	%xmm0, %xmm0
	cmpq	$8, %rsi
	jb	 .L1
	movl	$7, %eax
	nopl	(%rax,%rax)
.L2:
	movss	-28(%rdi,%rax,4), %xmm1
	addss	-24(%rdi,%rax,4), %xmm1
	addss	-20(%rdi,%rax,4), %xmm1
	addss	-16(%rdi,%rax,4), %xmm1
	addss	-12(%rdi,%rax,4), %xmm1
	addss	-8(%rdi,%rax,4), %xmm1
	addss	-4(%rdi,%rax,4), %xmm1
	addss	(%rdi,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$8, %rax
	cmpq	%rsi, %rax
	jb	 .L2
	addq	$-7, %rax
	cmpq	%rsi, %rax
	jb	 .L3
	jmp	 .L4
.L1:
	xorl	%eax, %eax
	cmpq	%rsi, %rax
	jae	 .L4
.L3:
	movl	%esi, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%rsi, %rcx
	andq	$7, %rdx
	je	 .L5
nopw	%cs:(%rax,%rax)
	nop
.L6:
	addss	(%rdi,%rax,4), %xmm0
	addq	$1, %rax
	addq	$-1, %rdx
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
	cmpq	%rax, %rsi
	jne	 .L7
.L4:
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jne	 .L8
	jnp	 .L0
.L8:
	cmpq	$4, %rsi
	jb	 .L9
	leaq	-4(%rsi), %r8
	movl	$3, %ecx
	cmpq	$12, %r8
	jae	 .L10
	xorl	%ebx, %ebx
.L17:
	movq	%rbx, %rax
nopw	%cs:(%rax,%rax)
	nop
.L11:
	movss	(%rdi,%rax,4), %xmm1
	movss	4(%rdi,%rax,4), %xmm2
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	divss	%xmm0, %xmm2
	movss	%xmm2, 4(%rdi,%rax,4)
	movss	8(%rdi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 8(%rdi,%rax,4)
	movss	(%rdi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	leaq	4(%rax), %rbx
	movq	%rbx, %rcx
	orq	$3, %rcx
	addq	$7, %rax
	cmpq	%rsi, %rax
	movq	%rbx, %rax
	jb	 .L11
	jmp	 .L12
.L9:
	xorl	%ebx, %ebx
.L12:
	cmpq	%rsi, %rbx
	jae	 .L0
	movq	%rsi, %r10
	subq	%rbx, %r10
	cmpq	$4, %r10
	jb	 .L13
	movq	%r10, %r8
	andq	$-4, %r8
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	-4(%r8), %rax
	movq	%rax, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L14
	movabsq	$9223372036854775804, %rax
	orq	$2, %rax
	andq	%r9, %rax
	leaq	(%rdi,%rbx,4), %r11
	addq	$16, %r11
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L15:
	movups	-16(%r11,%rcx,4), %xmm2
	movups	(%r11,%rcx,4), %xmm3
	divps	%xmm1, %xmm2
	movups	%xmm2, -16(%r11,%rcx,4)
	divps	%xmm1, %xmm3
	movups	%xmm3, (%r11,%rcx,4)
	addq	$8, %rcx
	addq	$-2, %rax
	jne	 .L15
	testb	$1, %r9b
	je	 .L16
.L19:
	addq	%rbx, %rcx
	movups	(%rdi,%rcx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rdi,%rcx,4)
.L16:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rbx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L13:
	movss	(%rdi,%rbx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rbx,4)
	addq	$1, %rbx
	cmpq	%rbx, %rsi
	jne	 .L13
.L0:
	popq	%rbx
	retq
.L10:
	shrq	$2, %r8
	leaq	12(%rdi), %r10
	movl	$16, %edx
	movq	%r8, %rax
	mulq	%rdx
	seto	%r9b
	leaq	(%rdi,%rax), %r11
	addq	$12, %r11
	xorl	%ebx, %ebx
	cmpq	%r10, %r11
	jb	 .L17
	testb	%r9b, %r9b
	jne	 .L17
	leaq	8(%rdi), %r10
	leaq	(%rdi,%rax), %rdx
	addq	$8, %rdx
	cmpq	%r10, %rdx
	jb	 .L17
	testb	%r9b, %r9b
	jne	 .L17
	leaq	4(%rdi), %r10
	leaq	(%rdi,%rax), %rdx
	addq	$4, %rdx
	cmpq	%r10, %rdx
	jb	 .L17
	testb	%r9b, %r9b
	jne	 .L17
	addq	%rdi, %rax
	cmpq	%rdi, %rax
	jb	 .L17
	testb	%r9b, %r9b
	jne	 .L17
	addq	$1, %r8
	movq	%r8, %r9
	andq	$-4, %r9
	leaq	(,%r9,4), %rbx
	leaq	3(,%r9,4), %rcx
	movaps	%xmm0, %xmm8
	shufps	$0, %xmm0, %xmm8
	movq	%r9, %r10
	movq	%rdi, %rax
	nopw	(%rax,%rax)
.L18:
	movss	48(%rax), %xmm2
	movss	32(%rax), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	16(%rax), %xmm4
	movss	(%rax), %xmm2
	unpcklps	%xmm4, %xmm2
	movlhps	%xmm3, %xmm2
	movss	4(%rax), %xmm7
	movss	8(%rax), %xmm5
	movss	12(%rax), %xmm4
	divps	%xmm8, %xmm2
	movss	52(%rax), %xmm6
	movss	36(%rax), %xmm1
	unpcklps	%xmm6, %xmm1
	movss	20(%rax), %xmm6
	unpcklps	%xmm6, %xmm7
	movlhps	%xmm1, %xmm7
	divps	%xmm8, %xmm7
	movss	56(%rax), %xmm6
	movss	40(%rax), %xmm1
	unpcklps	%xmm6, %xmm1
	movss	24(%rax), %xmm6
	unpcklps	%xmm6, %xmm5
	movlhps	%xmm1, %xmm5
	divps	%xmm8, %xmm5
	movss	60(%rax), %xmm6
	movss	44(%rax), %xmm1
	unpcklps	%xmm6, %xmm1
	movss	28(%rax), %xmm6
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
	movups	%xmm2, 32(%rax)
	movups	%xmm3, 48(%rax)
	movups	%xmm1, (%rax)
	movups	%xmm9, 16(%rax)
	addq	$64, %rax
	addq	$-4, %r10
	jne	 .L18
	cmpq	%r9, %r8
	jne	 .L17
	jmp	 .L12
.L14:
	xorl	%ecx, %ecx
	testb	$1, %r9b
	jne	 .L19
	jmp	 .L16