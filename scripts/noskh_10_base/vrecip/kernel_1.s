vrecip:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$4, %esi
	jb	 .L1
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L2
	movl	%eax, %r10d
	leaq	-1(%r10), %r9
	cmpq	$24, %r9
	jae	 .L3
	xorl	%eax, %eax
	jmp	 .L4
.L2:
	xorl	%eax, %eax
	jmp	 .L5
.L3:
	shrq	$3, %r9
	addq	$1, %r9
	movq	%r9, %r8
	andq	$-4, %r8
	leaq	(,%r8,8), %rax
	movaps	, %xmm8 <vrecip+0x54>
	movq	%r8, %rdx
	movq	%rdi, %rcx
	nopw	(%rax,%rax)
.L6:
	movss	96(%rcx), %xmm0
	movss	64(%rcx), %xmm1
	unpcklps	%xmm0, %xmm1
	movss	32(%rcx), %xmm0
	movss	(%rcx), %xmm2
	unpcklps	%xmm0, %xmm2
	movlhps	%xmm1, %xmm2
	movss	4(%rcx), %xmm3
	movss	8(%rcx), %xmm4
	movss	12(%rcx), %xmm1
	movaps	%xmm8, %xmm9
	divps	%xmm2, %xmm9
	movss	100(%rcx), %xmm0
	movss	68(%rcx), %xmm2
	unpcklps	%xmm0, %xmm2
	movss	36(%rcx), %xmm0
	unpcklps	%xmm0, %xmm3
	movlhps	%xmm2, %xmm3
	movaps	%xmm8, %xmm13
	divps	%xmm3, %xmm13
	movss	104(%rcx), %xmm2
	movss	72(%rcx), %xmm3
	unpcklps	%xmm2, %xmm3
	movss	40(%rcx), %xmm2
	unpcklps	%xmm2, %xmm4
	movlhps	%xmm3, %xmm4
	movaps	%xmm8, %xmm12
	divps	%xmm4, %xmm12
	movss	108(%rcx), %xmm2
	movss	76(%rcx), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	44(%rcx), %xmm2
	unpcklps	%xmm2, %xmm1
	movlhps	%xmm4, %xmm1
	movaps	%xmm8, %xmm10
	divps	%xmm1, %xmm10
	movss	112(%rcx), %xmm1
	movss	80(%rcx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	48(%rcx), %xmm1
	movss	16(%rcx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movaps	%xmm8, %xmm11
	divps	%xmm4, %xmm11
	movss	116(%rcx), %xmm1
	movss	84(%rcx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	52(%rcx), %xmm1
	movss	20(%rcx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movaps	%xmm8, %xmm6
	divps	%xmm4, %xmm6
	movss	120(%rcx), %xmm1
	movss	88(%rcx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	56(%rcx), %xmm1
	movss	24(%rcx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movaps	%xmm8, %xmm7
	divps	%xmm4, %xmm7
	movss	124(%rcx), %xmm1
	movss	92(%rcx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	60(%rcx), %xmm1
	movss	28(%rcx), %xmm5
	unpcklps	%xmm1, %xmm5
	movlhps	%xmm2, %xmm5
	movaps	%xmm8, %xmm4
	divps	%xmm5, %xmm4
	movaps	%xmm10, %xmm2
	movlhps	%xmm12, %xmm2
	movaps	%xmm9, %xmm14
	unpcklps	%xmm13, %xmm14
	shufps	$36, %xmm2, %xmm14
	movaps	%xmm4, %xmm2
	movlhps	%xmm7, %xmm2
	movaps	%xmm11, %xmm15
	unpcklps	%xmm6, %xmm15
	shufps	$36, %xmm2, %xmm15
	movaps	%xmm12, %xmm3
	unpcklps	%xmm10, %xmm3
	movaps	%xmm13, %xmm2
	shufps	$17, %xmm9, %xmm2
	shufps	$226, %xmm3, %xmm2
	movaps	%xmm7, %xmm3
	unpcklps	%xmm4, %xmm3
	movaps	%xmm6, %xmm0
	shufps	$17, %xmm11, %xmm0
	shufps	$226, %xmm3, %xmm0
	movaps	%xmm10, %xmm3
	unpckhpd	%xmm12, %xmm3
	movaps	%xmm9, %xmm1
	unpckhps	%xmm13, %xmm1
	shufps	$36, %xmm3, %xmm1
	movaps	%xmm4, %xmm3
	unpckhpd	%xmm7, %xmm3
	movaps	%xmm11, %xmm5
	unpckhps	%xmm6, %xmm5
	shufps	$36, %xmm3, %xmm5
	unpckhps	%xmm10, %xmm12
	shufps	$51, %xmm9, %xmm13
	shufps	$226, %xmm12, %xmm13
	unpckhps	%xmm4, %xmm7
	shufps	$51, %xmm11, %xmm6
	shufps	$226, %xmm7, %xmm6
	movups	%xmm6, 112(%rcx)
	movups	%xmm13, 96(%rcx)
	movups	%xmm5, 80(%rcx)
	movups	%xmm1, 64(%rcx)
	movups	%xmm0, 48(%rcx)
	movups	%xmm2, 32(%rcx)
	movups	%xmm15, 16(%rcx)
	movups	%xmm14, (%rcx)
	subq	$-128, %rcx
	addq	$-4, %rdx
	jne	 .L6
	cmpq	%r8, %r9
	je	 .L5
.L4:
	movss	, %xmm0 <vrecip+0x255>
nopw	%cs:(%rax,%rax)
	nop
.L7:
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
	movaps	%xmm0, %xmm1
	divss	16(%rdi,%rax,4), %xmm1
	movss	%xmm1, 16(%rdi,%rax,4)
	movaps	%xmm0, %xmm1
	divss	20(%rdi,%rax,4), %xmm1
	movss	%xmm1, 20(%rdi,%rax,4)
	movaps	%xmm0, %xmm1
	divss	24(%rdi,%rax,4), %xmm1
	movss	%xmm1, 24(%rdi,%rax,4)
	movaps	%xmm0, %xmm1
	divss	28(%rdi,%rax,4), %xmm1
	movss	%xmm1, 28(%rdi,%rax,4)
	addq	$8, %rax
	cmpq	%r10, %rax
	jb	 .L7
.L5:
	testb	$4, %sil
	je	 .L1
	movl	%eax, %ecx
	movss	, %xmm0 <vrecip+0x2ef>
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rcx,4), %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	movl	%eax, %ecx
	orl	$1, %ecx
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rcx,4), %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	movl	%eax, %ecx
	orl	$2, %ecx
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rcx,4), %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	movl	%eax, %ecx
	orl	$3, %ecx
	divss	(%rdi,%rcx,4), %xmm0
	movss	%xmm0, (%rdi,%rcx,4)
	orl	$4, %eax
.L1:
	cmpl	%esi, %eax
	jge	 .L0
	cltq
	movslq	%esi, %r11
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$4, %r10
	jb	 .L8
	movq	%r10, %r8
	andq	$-4, %r8
	leaq	-4(%r8), %rcx
	movq	%rcx, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L9
	movq	%r9, %rdx
	andq	$-2, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$16, %rcx
	xorl	%esi, %esi
	movaps	, %xmm0 <vrecip+0x386>
nopw	%cs:(%rax,%rax)
.L10:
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
	jne	 .L10
	testb	$1, %r9b
	je	 .L11
.L13:
	addq	%rax, %rsi
	movups	(%rdi,%rsi,4), %xmm0
	movaps	, %xmm1 <vrecip+0x3cc>
	divps	%xmm0, %xmm1
	movups	%xmm1, (%rdi,%rsi,4)
.L11:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
.L8:
	movss	, %xmm0 <vrecip+0x3e3>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L12:
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L12
.L0:
	retq
.L9:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L13
	jmp	 .L11