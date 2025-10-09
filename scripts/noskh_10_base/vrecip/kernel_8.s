vrecip:
	.cfi_startproc
	pushq	%rbx
	testq	%rsi, %rsi
	je	 .L0
	cmpq	$4, %rsi
	jb	 .L1
	movq	%rsi, %r8
	andq	$-4, %r8
	cmpq	$5, %r8
	movl	$4, %eax
	movl	$4, %r9d
	cmovaeq	%r8, %r9
	addq	$-1, %r9
	cmpq	$12, %r9
	jae	 .L2
	xorl	%ecx, %ecx
.L10:
	movss	, %xmm0 <vrecip+0x46>
nopw	%cs:(%rax,%rax)
.L3:
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rcx,4), %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	movaps	%xmm0, %xmm1
	divss	4(%rdi,%rcx,4), %xmm1
	movss	%xmm1, 4(%rdi,%rcx,4)
	movaps	%xmm0, %xmm1
	divss	8(%rdi,%rcx,4), %xmm1
	movss	%xmm1, 8(%rdi,%rcx,4)
	movaps	%xmm0, %xmm1
	divss	12(%rdi,%rcx,4), %xmm1
	movss	%xmm1, 12(%rdi,%rcx,4)
	addq	$4, %rcx
	cmpq	%r8, %rcx
	jb	 .L3
	jmp	 .L4
.L1:
	xorl	%ecx, %ecx
.L4:
	cmpq	%rsi, %rcx
	jae	 .L0
	movq	%rsi, %r10
	subq	%rcx, %r10
	cmpq	$4, %r10
	jb	 .L5
	movq	%r10, %r8
	andq	$-4, %r8
	leaq	-4(%r8), %rax
	movq	%rax, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	 .L6
	movabsq	$9223372036854775804, %rax
	orq	$2, %rax
	andq	%r9, %rax
	leaq	(%rdi,%rcx,4), %r11
	addq	$16, %r11
	xorl	%edx, %edx
	movaps	, %xmm0 <vrecip+0xf1>
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L7:
	movups	-16(%r11,%rdx,4), %xmm1
	movups	(%r11,%rdx,4), %xmm2
	movaps	%xmm0, %xmm3
	divps	%xmm1, %xmm3
	movups	%xmm3, -16(%r11,%rdx,4)
	movaps	%xmm0, %xmm1
	divps	%xmm2, %xmm1
	movups	%xmm1, (%r11,%rdx,4)
	addq	$8, %rdx
	addq	$-2, %rax
	jne	 .L7
	testb	$1, %r9b
	je	 .L8
.L12:
	addq	%rcx, %rdx
	movups	(%rdi,%rdx,4), %xmm0
	movaps	, %xmm1 <vrecip+0x140>
	divps	%xmm0, %xmm1
	movups	%xmm1, (%rdi,%rdx,4)
.L8:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rcx
.L5:
	movss	, %xmm0 <vrecip+0x157>
	nopw	(%rax,%rax)
.L9:
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rcx,4), %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rsi
	jne	 .L9
.L0:
	popq	%rbx
	retq
.L2:
	cmpq	$5, %r8
	cmovaeq	%r8, %rax
	addq	$-1, %rax
	shrq	$2, %rax
	leaq	12(%rdi), %r10
	movl	$16, %ecx
	mulq	%rcx
	seto	%bl
	leaq	(%rdi,%rax), %r11
	addq	$12, %r11
	xorl	%ecx, %ecx
	cmpq	%r10, %r11
	jb	 .L10
	testb	%bl, %bl
	jne	 .L10
	leaq	8(%rdi), %r10
	leaq	(%rdi,%rax), %rdx
	addq	$8, %rdx
	cmpq	%r10, %rdx
	jb	 .L10
	testb	%bl, %bl
	jne	 .L10
	leaq	4(%rdi), %r10
	leaq	(%rdi,%rax), %rdx
	addq	$4, %rdx
	cmpq	%r10, %rdx
	jb	 .L10
	testb	%bl, %bl
	jne	 .L10
	addq	%rdi, %rax
	cmpq	%rdi, %rax
	jb	 .L10
	testb	%bl, %bl
	jne	 .L10
	shrq	$2, %r9
	addq	$1, %r9
	movq	%r9, %r10
	andq	$-4, %r10
	leaq	(,%r10,4), %rcx
	movaps	, %xmm8 <vrecip+0x21f>
	movq	%r10, %rdx
	movq	%rdi, %rax
nopw	%cs:(%rax,%rax)
	nop
.L11:
	movss	48(%rax), %xmm1
	movss	32(%rax), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	16(%rax), %xmm1
	movss	(%rax), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movss	4(%rax), %xmm5
	movss	8(%rax), %xmm6
	movss	12(%rax), %xmm3
	movaps	%xmm8, %xmm1
	divps	%xmm4, %xmm1
	movss	52(%rax), %xmm2
	movss	36(%rax), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	20(%rax), %xmm2
	unpcklps	%xmm2, %xmm5
	movlhps	%xmm4, %xmm5
	movaps	%xmm8, %xmm0
	divps	%xmm5, %xmm0
	movss	56(%rax), %xmm4
	movss	40(%rax), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	24(%rax), %xmm4
	unpcklps	%xmm4, %xmm6
	movlhps	%xmm5, %xmm6
	movaps	%xmm8, %xmm4
	divps	%xmm6, %xmm4
	movss	60(%rax), %xmm5
	movss	44(%rax), %xmm6
	unpcklps	%xmm5, %xmm6
	movss	28(%rax), %xmm5
	unpcklps	%xmm5, %xmm3
	movlhps	%xmm6, %xmm3
	movaps	%xmm8, %xmm5
	divps	%xmm3, %xmm5
	movaps	%xmm4, %xmm3
	unpcklps	%xmm5, %xmm3
	movaps	%xmm0, %xmm6
	shufps	$17, %xmm1, %xmm6
	shufps	$226, %xmm3, %xmm6
	movaps	%xmm5, %xmm3
	movlhps	%xmm4, %xmm3
	movaps	%xmm1, %xmm7
	unpcklps	%xmm0, %xmm7
	shufps	$36, %xmm3, %xmm7
	movaps	%xmm4, %xmm3
	unpckhps	%xmm5, %xmm3
	movaps	%xmm0, %xmm2
	shufps	$51, %xmm1, %xmm2
	shufps	$226, %xmm3, %xmm2
	unpckhpd	%xmm4, %xmm5
	unpckhps	%xmm0, %xmm1
	shufps	$36, %xmm5, %xmm1
	movups	%xmm1, 32(%rax)
	movups	%xmm2, 48(%rax)
	movups	%xmm7, (%rax)
	movups	%xmm6, 16(%rax)
	addq	$64, %rax
	addq	$-4, %rdx
	jne	 .L11
	cmpq	%r10, %r9
	jne	 .L10
	jmp	 .L4
.L6:
	xorl	%edx, %edx
	testb	$1, %r9b
	jne	 .L12
	jmp	 .L8