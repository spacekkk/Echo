norm:
	.cfi_startproc
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %ecx
	leaq	-1(%rcx), %rbx
	movl	%ecx, %eax
	andl	$7, %eax
	cmpq	$7, %rbx
	jae	 .L1
	xorps	%xmm1, %xmm1
	xorl	%ebx, %ebx
	jmp	 .L2
.L1:
	andl	$-8, %ecx
	xorps	%xmm1, %xmm1
	xorl	%ebx, %ebx
	nopl	(%rax)
.L3:
	addss	(%rdi,%rbx,4), %xmm1
	addss	4(%rdi,%rbx,4), %xmm1
	addss	8(%rdi,%rbx,4), %xmm1
	addss	12(%rdi,%rbx,4), %xmm1
	addss	16(%rdi,%rbx,4), %xmm1
	addss	20(%rdi,%rbx,4), %xmm1
	addss	24(%rdi,%rbx,4), %xmm1
	addss	28(%rdi,%rbx,4), %xmm1
	addq	$8, %rbx
	cmpq	%rbx, %rcx
	jne	 .L3
.L2:
	testq	%rax, %rax
	je	 .L4
	leaq	(%rdi,%rbx,4), %rcx
	xorl	%ebx, %ebx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	addss	(%rcx,%rbx,4), %xmm1
	addq	$1, %rbx
	cmpq	%rbx, %rax
	jne	 .L5
.L4:
	leal	3(%rdx), %r8d
	testl	%edx, %edx
	cmovnsl	%edx, %r8d
	andl	$-4, %r8d
	movss	, %xmm9 <norm+0xa5>
	divss	%xmm1, %xmm9
	cmpl	$4, %edx
	jl	 .L6
	movslq	%r8d, %r11
	cmpq	$5, %r11
	movl	$4, %eax
	movl	$4, %r9d
	cmovgeq	%r11, %r9
	addq	$-1, %r9
	cmpq	$12, %r9
	jb	 .L7
	cmpq	$5, %r11
	cmovgeq	%r11, %rax
	leaq	(%rdi,%rax,4), %rcx
	cmpq	%rsi, %rcx
	jbe	 .L8
	leaq	(%rsi,%rax,4), %rax
	cmpq	%rdi, %rax
	jbe	 .L8
.L7:
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L9:
	movss	(%rdi,%rax,4), %xmm0
	mulss	%xmm9, %xmm0
	movss	%xmm0, (%rsi,%rax,4)
	movss	4(%rdi,%rax,4), %xmm0
	mulss	%xmm9, %xmm0
	movss	%xmm0, 4(%rsi,%rax,4)
	movss	8(%rdi,%rax,4), %xmm0
	mulss	%xmm9, %xmm0
	movss	%xmm0, 8(%rsi,%rax,4)
	movss	12(%rdi,%rax,4), %xmm0
	mulss	%xmm9, %xmm0
	movss	%xmm0, 12(%rsi,%rax,4)
	addq	$4, %rax
	cmpq	%r11, %rax
	jl	 .L9
.L6:
	cmpl	%edx, %r8d
	jge	 .L0
	movslq	%r8d, %rax
	movslq	%edx, %r11
	movq	%r11, %r9
	subq	%rax, %r9
	cmpq	$8, %r9
	jb	 .L10
	leaq	(%rsi,%rax,4), %rcx
	leaq	(%rdi,%r11,4), %rbx
	cmpq	%rbx, %rcx
	jae	 .L11
	leaq	(%rsi,%r11,4), %rcx
	leaq	(%rdi,%rax,4), %rbx
	cmpq	%rcx, %rbx
	jb	 .L10
.L11:
	movq	%r9, %r8
	andq	$-8, %r8
	movaps	%xmm9, %xmm1
	shufps	$0, %xmm9, %xmm1
	leaq	-8(%r8), %rcx
	movq	%rcx, %r10
	shrq	$3, %r10
	addq	$1, %r10
	testq	%rcx, %rcx
	je	 .L12
	movq	%r10, %rcx
	andq	$-2, %rcx
	leaq	(%rsi,%rax,4), %r14
	addq	$48, %r14
	leaq	(%rdi,%rax,4), %r15
	addq	$48, %r15
	xorl	%ebx, %ebx
	nopl	(%rax)
.L13:
	movups	-48(%r15,%rbx,4), %xmm0
	movups	-32(%r15,%rbx,4), %xmm2
	mulps	%xmm1, %xmm0
	mulps	%xmm1, %xmm2
	movups	%xmm0, -48(%r14,%rbx,4)
	movups	%xmm2, -32(%r14,%rbx,4)
	movups	-16(%r15,%rbx,4), %xmm0
	movups	(%r15,%rbx,4), %xmm2
	mulps	%xmm1, %xmm0
	mulps	%xmm1, %xmm2
	movups	%xmm0, -16(%r14,%rbx,4)
	movups	%xmm2, (%r14,%rbx,4)
	addq	$16, %rbx
	addq	$-2, %rcx
	jne	 .L13
	testb	$1, %r10b
	je	 .L14
.L19:
	addq	%rax, %rbx
	movups	(%rdi,%rbx,4), %xmm0
	movups	16(%rdi,%rbx,4), %xmm2
	mulps	%xmm1, %xmm0
	mulps	%xmm1, %xmm2
	movups	%xmm0, (%rsi,%rbx,4)
	movups	%xmm2, 16(%rsi,%rbx,4)
.L14:
	cmpq	%r8, %r9
	je	 .L0
	addq	%r8, %rax
.L10:
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%r11, %rcx
	andq	$3, %rdx
	je	 .L15
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L16:
	movss	(%rdi,%rax,4), %xmm0
	mulss	%xmm9, %xmm0
	movss	%xmm0, (%rsi,%rax,4)
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L16
.L15:
	cmpq	$3, %rcx
	jb	 .L0
	nop
.L17:
	movss	(%rdi,%rax,4), %xmm0
	mulss	%xmm9, %xmm0
	movss	%xmm0, (%rsi,%rax,4)
	movss	4(%rdi,%rax,4), %xmm0
	mulss	%xmm9, %xmm0
	movss	%xmm0, 4(%rsi,%rax,4)
	movss	8(%rdi,%rax,4), %xmm0
	mulss	%xmm9, %xmm0
	movss	%xmm0, 8(%rsi,%rax,4)
	movss	12(%rdi,%rax,4), %xmm0
	mulss	%xmm9, %xmm0
	movss	%xmm0, 12(%rsi,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r11
	jne	 .L17
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.L8:
	shrq	$2, %r9
	addq	$1, %r9
	movq	%r9, %r10
	andq	$-4, %r10
	leaq	(,%r10,4), %rax
	movaps	%xmm9, %xmm8
	shufps	$0, %xmm9, %xmm8
	xorl	%ecx, %ecx
	movq	%r10, %rbx
nopw	%cs:(%rax,%rax)
.L18:
	movss	48(%rdi,%rcx), %xmm2
	movss	32(%rdi,%rcx), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	16(%rdi,%rcx), %xmm4
	movss	(%rdi,%rcx), %xmm0
	unpcklps	%xmm4, %xmm0
	movlhps	%xmm3, %xmm0
	movss	4(%rdi,%rcx), %xmm3
	movss	8(%rdi,%rcx), %xmm4
	movss	12(%rdi,%rcx), %xmm5
	mulps	%xmm8, %xmm0
	movss	52(%rdi,%rcx), %xmm6
	movss	36(%rdi,%rcx), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	20(%rdi,%rcx), %xmm6
	unpcklps	%xmm6, %xmm3
	movlhps	%xmm7, %xmm3
	mulps	%xmm8, %xmm3
	movss	56(%rdi,%rcx), %xmm6
	movss	40(%rdi,%rcx), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	24(%rdi,%rcx), %xmm6
	unpcklps	%xmm6, %xmm4
	movlhps	%xmm7, %xmm4
	mulps	%xmm8, %xmm4
	movss	60(%rdi,%rcx), %xmm6
	movss	44(%rdi,%rcx), %xmm7
	unpcklps	%xmm6, %xmm7
	movss	28(%rdi,%rcx), %xmm6
	unpcklps	%xmm6, %xmm5
	movlhps	%xmm7, %xmm5
	mulps	%xmm8, %xmm5
	movaps	%xmm5, %xmm6
	movlhps	%xmm4, %xmm6
	movaps	%xmm0, %xmm7
	unpcklps	%xmm3, %xmm7
	shufps	$36, %xmm6, %xmm7
	movaps	%xmm4, %xmm6
	unpcklps	%xmm5, %xmm6
	movaps	%xmm3, %xmm1
	shufps	$17, %xmm0, %xmm1
	shufps	$226, %xmm6, %xmm1
	movaps	%xmm5, %xmm6
	unpckhpd	%xmm4, %xmm6
	movaps	%xmm0, %xmm2
	unpckhps	%xmm3, %xmm2
	shufps	$36, %xmm6, %xmm2
	unpckhps	%xmm5, %xmm4
	shufps	$51, %xmm0, %xmm3
	shufps	$226, %xmm4, %xmm3
	movups	%xmm3, 48(%rsi,%rcx)
	movups	%xmm2, 32(%rsi,%rcx)
	movups	%xmm1, 16(%rsi,%rcx)
	movups	%xmm7, (%rsi,%rcx)
	addq	$64, %rcx
	addq	$-4, %rbx
	jne	 .L18
	cmpq	%r10, %r9
	jne	 .L9
	jmp	 .L6
.L12:
	xorl	%ebx, %ebx
	testb	$1, %r10b
	jne	 .L19
	jmp	 .L14