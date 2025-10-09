vrecip:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$4, %esi
	jb	 .L1
	leal	-4(%rsi), %r10d
	cmpl	$12, %r10d
	jae	 .L2
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	movq	%r10, %r9
	shrq	$2, %r9
	addq	$1, %r9
	movl	%r9d, %r8d
	andl	$-4, %r8d
	leaq	(,%r8,4), %rax
	movaps	, %xmm8 <vrecip+0x46>
	movq	%r8, %rdx
	movq	%rdi, %rcx
	nopl	(%rax)
.L4:
	movss	48(%rcx), %xmm1
	movss	32(%rcx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	16(%rcx), %xmm1
	movss	(%rcx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movss	4(%rcx), %xmm5
	movss	8(%rcx), %xmm6
	movss	12(%rcx), %xmm3
	movaps	%xmm8, %xmm1
	divps	%xmm4, %xmm1
	movss	52(%rcx), %xmm2
	movss	36(%rcx), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	20(%rcx), %xmm2
	unpcklps	%xmm2, %xmm5
	movlhps	%xmm4, %xmm5
	movaps	%xmm8, %xmm0
	divps	%xmm5, %xmm0
	movss	56(%rcx), %xmm4
	movss	40(%rcx), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	24(%rcx), %xmm4
	unpcklps	%xmm4, %xmm6
	movlhps	%xmm5, %xmm6
	movaps	%xmm8, %xmm4
	divps	%xmm6, %xmm4
	movss	60(%rcx), %xmm5
	movss	44(%rcx), %xmm6
	unpcklps	%xmm5, %xmm6
	movss	28(%rcx), %xmm5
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
	movups	%xmm1, 32(%rcx)
	movups	%xmm2, 48(%rcx)
	movups	%xmm7, (%rcx)
	movups	%xmm6, 16(%rcx)
	addq	$64, %rcx
	addq	$-4, %rdx
	jne	 .L4
	cmpq	%r8, %r9
	je	 .L1
.L3:
	movss	, %xmm0 <vrecip+0x146>
nopw	%cs:(%rax,%rax)
.L5:
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	movaps	%xmm0, %xmm1
	divss	4(%rdi,%rax,4), %xmm1
	movss	%xmm1, 4(%rdi,%rax,4)
	movaps	%xmm0, %xmm1
	divss	8(%rdi,%rax,4), %xmm1
	movss	%xmm1, 8(%rdi,%rax,4)
	movaps	%xmm0, %xmm1
	divss	12(%rdi,%rax,4), %xmm1
	movss	%xmm1, 12(%rdi,%rax,4)
	addq	$4, %rax
	cmpq	%r10, %rax
	jbe	 .L5
.L1:
	cmpl	%esi, %eax
	jge	 .L0
	movl	%eax, %eax
	movl	%esi, %r11d
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$4, %r10
	jb	 .L6
	movq	%r10, %r8
	andq	$-4, %r8
	leaq	-4(%r8), %rcx
	movq	%rcx, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L7
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$16, %rcx
	xorl	%esi, %esi
	movaps	, %xmm0 <vrecip+0x1e7>
	nopw	(%rax,%rax)
.L8:
	movups	-16(%rcx,%rsi,4), %xmm1
	movups	(%rcx,%rsi,4), %xmm2
	movaps	%xmm0, %xmm3
	divps	%xmm1, %xmm3
	movups	%xmm3, -16(%rcx,%rsi,4)
	movaps	%xmm0, %xmm1
	divps	%xmm2, %xmm1
	movups	%xmm1, (%rcx,%rsi,4)
	addq	$8, %rsi
	addq	$-2, %rdx
	jne	 .L8
	testb	$1, %r9b
	je	 .L9
.L11:
	addq	%rax, %rsi
	movups	(%rdi,%rsi,4), %xmm0
	movaps	, %xmm1 <vrecip+0x22c>
	divps	%xmm0, %xmm1
	movups	%xmm1, (%rdi,%rsi,4)
.L9:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
.L6:
	movss	, %xmm0 <vrecip+0x243>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L10
.L0:
	retq
.L7:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L11
	jmp	 .L9