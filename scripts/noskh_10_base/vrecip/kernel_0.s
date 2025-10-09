vrecip:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-4, %eax
	xorl	%r8d, %r8d
	cmpl	$4, %esi
	cmovael	%eax, %r8d
	testl	%r8d, %r8d
	je	 .L1
	leal	-1(%r8), %eax
	movl	%eax, %ecx
	shrl	$2, %ecx
	addl	$1, %ecx
	cmpl	$12, %eax
	jae	 .L2
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
	jmp	 .L3
.L2:
	movl	%ecx, %r10d
	andl	$-4, %r10d
	leaq	(,%r10,4), %r9
	movaps	, %xmm8 <vrecip+0x53>
	movq	%r10, %rax
	movq	%rdi, %rdx
	nopl	(%rax)
.L4:
	movss	48(%rdx), %xmm1
	movss	32(%rdx), %xmm2
	unpcklps	%xmm1, %xmm2
	movss	16(%rdx), %xmm1
	movss	(%rdx), %xmm4
	unpcklps	%xmm1, %xmm4
	movlhps	%xmm2, %xmm4
	movss	4(%rdx), %xmm5
	movss	8(%rdx), %xmm6
	movss	12(%rdx), %xmm3
	movaps	%xmm8, %xmm1
	divps	%xmm4, %xmm1
	movss	52(%rdx), %xmm2
	movss	36(%rdx), %xmm4
	unpcklps	%xmm2, %xmm4
	movss	20(%rdx), %xmm2
	unpcklps	%xmm2, %xmm5
	movlhps	%xmm4, %xmm5
	movaps	%xmm8, %xmm0
	divps	%xmm5, %xmm0
	movss	56(%rdx), %xmm4
	movss	40(%rdx), %xmm5
	unpcklps	%xmm4, %xmm5
	movss	24(%rdx), %xmm4
	unpcklps	%xmm4, %xmm6
	movlhps	%xmm5, %xmm6
	movaps	%xmm8, %xmm4
	divps	%xmm6, %xmm4
	movss	60(%rdx), %xmm5
	movss	44(%rdx), %xmm6
	unpcklps	%xmm5, %xmm6
	movss	28(%rdx), %xmm5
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
	movups	%xmm1, 32(%rdx)
	movups	%xmm2, 48(%rdx)
	movups	%xmm7, (%rdx)
	movups	%xmm6, 16(%rdx)
	addq	$64, %rdx
	addq	$-4, %rax
	jne	 .L4
	cmpq	%rcx, %r10
	je	 .L1
.L3:
	subq	%r10, %rcx
	shlq	$4, %r10
	movaps	, %xmm0 <vrecip+0x15c>
	movq	%rdi, %rax
	nop
.L5:
	movups	(%rax,%r9,4), %xmm1
	movaps	%xmm0, %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rax,%r10)
	addq	$16, %rax
	addq	$-1, %rcx
	jne	 .L5
.L1:
	cmpl	%esi, %r8d
	jge	 .L0
	movslq	%r8d, %rax
	movslq	%esi, %r11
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
	movaps	, %xmm0 .L8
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
	movaps	, %xmm1 <vrecip+0x20c>
	divps	%xmm0, %xmm1
	movups	%xmm1, (%rdi,%rsi,4)
.L9:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
.L6:
	movss	, %xmm0 <vrecip+0x223>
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