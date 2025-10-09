norm:
	.cfi_startproc
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	subl	$8, %r8d
	jae	 .L1
	xorl	%ebx, %ebx
	xorps	%xmm0, %xmm0
	cmpl	%edx, %ebx
	jl	 .L2
	jmp	 .L3
.L1:
	movl	%r8d, %ecx
	xorps	%xmm0, %xmm0
	xorl	%ebx, %ebx
	nopw	(%rax,%rax)
.L4:
	movss	(%rsi,%rbx,4), %xmm1
	movss	16(%rsi,%rbx,4), %xmm2
	addss	4(%rsi,%rbx,4), %xmm1
	addss	8(%rsi,%rbx,4), %xmm1
	addss	12(%rsi,%rbx,4), %xmm1
	addss	20(%rsi,%rbx,4), %xmm2
	addss	24(%rsi,%rbx,4), %xmm2
	addss	28(%rsi,%rbx,4), %xmm2
	addss	%xmm0, %xmm1
	movaps	%xmm2, %xmm0
	addss	%xmm1, %xmm0
	addq	$8, %rbx
	cmpq	%rcx, %rbx
	jbe	 .L4
	movl	%edx, %ebx
	andl	$-8, %ebx
	cmpl	%edx, %ebx
	jge	 .L3
.L2:
	movl	%ebx, %ecx
	notl	%ebx
	addl	%edx, %ebx
	movl	%edx, %eax
	andl	$7, %eax
	je	 .L5
	nopl	(%rax)
.L6:
	addss	(%rsi,%rcx,4), %xmm0
	addq	$1, %rcx
	addl	$-1, %eax
	jne	 .L6
.L5:
	cmpl	$7, %ebx
	jb	 .L3
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	addss	(%rsi,%rcx,4), %xmm0
	addss	4(%rsi,%rcx,4), %xmm0
	addss	8(%rsi,%rcx,4), %xmm0
	addss	12(%rsi,%rcx,4), %xmm0
	addss	16(%rsi,%rcx,4), %xmm0
	addss	20(%rsi,%rcx,4), %xmm0
	addss	24(%rsi,%rcx,4), %xmm0
	addss	28(%rsi,%rcx,4), %xmm0
	addq	$8, %rcx
	cmpl	%edx, %ecx
	jl	 .L7
.L3:
	xorps	%xmm1, %xmm1
	ucomiss	%xmm0, %xmm1
	jae	 .L0
	xorl	%ecx, %ecx
	cmpl	$8, %edx
	jb	 .L8
	movslq	%r8d, %r10
	cmpq	$8, %r10
	movl	$7, %eax
	movl	$7, %r8d
	cmovgeq	%r10, %r8
	cmpq	$24, %r8
	jb	 .L9
	cmpq	$8, %r10
	cmovgeq	%r10, %rax
	movabsq	$9223372036854775800, %rcx
	andq	%rax, %rcx
	leaq	(%rsi,%rcx,4), %rax
	addq	$32, %rax
	cmpq	%rdi, %rax
	jbe	 .L10
	leaq	(%rdi,%rcx,4), %rax
	addq	$32, %rax
	cmpq	%rsi, %rax
	jbe	 .L10
.L9:
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L11:
	movss	(%rsi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	movss	4(%rsi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 4(%rdi,%rcx,4)
	movss	8(%rsi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 8(%rdi,%rcx,4)
	movss	12(%rsi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 12(%rdi,%rcx,4)
	movss	16(%rsi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 16(%rdi,%rcx,4)
	movss	20(%rsi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 20(%rdi,%rcx,4)
	movss	24(%rsi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 24(%rdi,%rcx,4)
	movss	28(%rsi,%rcx,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 28(%rdi,%rcx,4)
	addq	$8, %rcx
	cmpq	%r10, %rcx
	jle	 .L11
.L8:
	cmpl	%edx, %ecx
	jge	 .L0
	movl	%ecx, %eax
	movl	%edx, %r11d
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$4, %r10
	jb	 .L12
	leaq	(%rdi,%rax,4), %rcx
	leaq	(%rsi,%r11,4), %rdx
	cmpq	%rdx, %rcx
	jae	 .L13
	leaq	(%rdi,%r11,4), %rcx
	leaq	(%rsi,%rax,4), %rdx
	cmpq	%rcx, %rdx
	jb	 .L12
.L13:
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
	movabsq	$9223372036854775800, %rdx
	orq	$6, %rdx
	andq	%r9, %rdx
	leaq	(%rdi,%rax,4), %r14
	addq	$16, %r14
	leaq	(%rsi,%rax,4), %rcx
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
	jmp	 .L16
.L10:
	shrq	$3, %r8
	addq	$1, %r8
	movabsq	$2305843009213693948, %r9
	andq	%r8, %r9
	leaq	(,%r9,8), %rcx
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	movaps	%xmm1, -24(%rsp)
	leaq	124(%rsi), %r11
	xorl	%eax, %eax
	movq	%r9, %rbx
	nopl	(%rax,%rax)
.L17:
	movss	-28(%r11,%rax), %xmm1
	movss	-60(%r11,%rax), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	-92(%r11,%rax), %xmm1
	movss	-124(%r11,%rax), %xmm9
	unpcklps	%xmm1, %xmm9
	movlhps	%xmm2, %xmm9
	movss	-120(%r11,%rax), %xmm15
	movss	-116(%r11,%rax), %xmm13
	movss	-112(%r11,%rax), %xmm10
	movaps	-24(%rsp), %xmm2
	divps	%xmm2, %xmm9
	movss	-24(%r11,%rax), %xmm1
	movss	-56(%r11,%rax), %xmm3
	unpcklps	%xmm1, %xmm3
	movss	-88(%r11,%rax), %xmm1
	unpcklps	%xmm1, %xmm15
	movlhps	%xmm3, %xmm15
	divps	%xmm2, %xmm15
	movss	-20(%r11,%rax), %xmm1
	movss	-52(%r11,%rax), %xmm3
	unpcklps	%xmm1, %xmm3
	movss	-84(%r11,%rax), %xmm1
	unpcklps	%xmm1, %xmm13
	movlhps	%xmm3, %xmm13
	divps	%xmm2, %xmm13
	movss	-16(%r11,%rax), %xmm1
	movss	-48(%r11,%rax), %xmm3
	unpcklps	%xmm1, %xmm3
	movss	-80(%r11,%rax), %xmm1
	unpcklps	%xmm1, %xmm10
	movlhps	%xmm3, %xmm10
	divps	%xmm2, %xmm10
	movss	-12(%r11,%rax), %xmm1
	movss	-44(%r11,%rax), %xmm3
	unpcklps	%xmm1, %xmm3
	movss	-76(%r11,%rax), %xmm1
	movss	-108(%r11,%rax), %xmm12
	unpcklps	%xmm1, %xmm12
	movlhps	%xmm3, %xmm12
	divps	%xmm2, %xmm12
	movss	-8(%r11,%rax), %xmm1
	movss	-40(%r11,%rax), %xmm3
	unpcklps	%xmm1, %xmm3
	movss	-72(%r11,%rax), %xmm1
	movss	-104(%r11,%rax), %xmm7
	unpcklps	%xmm1, %xmm7
	movlhps	%xmm3, %xmm7
	divps	%xmm2, %xmm7
	movss	-4(%r11,%rax), %xmm1
	movss	-36(%r11,%rax), %xmm3
	unpcklps	%xmm1, %xmm3
	movss	-68(%r11,%rax), %xmm5
	movss	-100(%r11,%rax), %xmm1
	unpcklps	%xmm5, %xmm1
	movlhps	%xmm3, %xmm1
	divps	%xmm2, %xmm1
	movss	(%r11,%rax), %xmm5
	movss	-32(%r11,%rax), %xmm3
	unpcklps	%xmm5, %xmm3
	movss	-64(%r11,%rax), %xmm11
	movss	-96(%r11,%rax), %xmm5
	unpcklps	%xmm11, %xmm5
	movlhps	%xmm3, %xmm5
	divps	%xmm2, %xmm5
	movaps	%xmm10, %xmm3
	movlhps	%xmm13, %xmm3
	movaps	%xmm9, %xmm11
	unpcklps	%xmm15, %xmm11
	shufps	$36, %xmm3, %xmm11
	movaps	%xmm5, %xmm3
	movlhps	%xmm1, %xmm3
	movaps	%xmm12, %xmm8
	unpcklps	%xmm7, %xmm8
	shufps	$36, %xmm3, %xmm8
	movaps	%xmm13, %xmm4
	unpcklps	%xmm10, %xmm4
	movaps	%xmm15, %xmm14
	shufps	$17, %xmm9, %xmm14
	shufps	$226, %xmm4, %xmm14
	movaps	%xmm1, %xmm4
	unpcklps	%xmm5, %xmm4
	movaps	%xmm7, %xmm3
	shufps	$17, %xmm12, %xmm3
	shufps	$226, %xmm4, %xmm3
	movaps	%xmm10, %xmm4
	unpckhpd	%xmm13, %xmm4
	movaps	%xmm9, %xmm2
	unpckhps	%xmm15, %xmm2
	shufps	$36, %xmm4, %xmm2
	movaps	%xmm5, %xmm4
	unpckhpd	%xmm1, %xmm4
	movaps	%xmm12, %xmm6
	unpckhps	%xmm7, %xmm6
	shufps	$36, %xmm4, %xmm6
	unpckhps	%xmm10, %xmm13
	shufps	$51, %xmm9, %xmm15
	shufps	$226, %xmm13, %xmm15
	unpckhps	%xmm5, %xmm1
	shufps	$51, %xmm12, %xmm7
	shufps	$226, %xmm1, %xmm7
	movups	%xmm7, 112(%rdi,%rax)
	movups	%xmm15, 96(%rdi,%rax)
	movups	%xmm6, 80(%rdi,%rax)
	movups	%xmm2, 64(%rdi,%rax)
	movups	%xmm3, 48(%rdi,%rax)
	movups	%xmm14, 32(%rdi,%rax)
	movups	%xmm8, 16(%rdi,%rax)
	movups	%xmm11, (%rdi,%rax)
	subq	$-128, %rax
	addq	$-4, %rbx
	jne	 .L17
	cmpq	%r9, %r8
	jne	 .L11
	jmp	 .L8
.L14:
	xorl	%ebx, %ebx
.L16:
	testb	$1, %r9b
	je	 .L18
	addq	%rax, %rbx
	movups	(%rsi,%rbx,4), %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rdi,%rbx,4)
.L18:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
.L12:
	movl	%r11d, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	testb	$1, %dl
	je	 .L19
	movss	(%rsi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	addq	$1, %rax
.L19:
	addq	%r11, %rcx
	je	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L20:
	movss	(%rsi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	movss	4(%rsi,%rax,4), %xmm1
	divss	%xmm0, %xmm1
	movss	%xmm1, 4(%rdi,%rax,4)
	addq	$2, %rax
	cmpq	%rax, %r11
	jne	 .L20
.L0:
	popq	%rbx
	popq	%r14
	retq