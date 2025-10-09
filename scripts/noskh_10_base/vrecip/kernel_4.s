vrecip:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-4, %eax
	je	 .L1
	movl	%eax, %r10d
	leaq	-1(%r10), %r9
	cmpq	$12, %r9
	jae	 .L2
	xorl	%ecx, %ecx
	jmp	 .L3
.L1:
	xorl	%ecx, %ecx
	jmp	 .L4
.L2:
	shrq	$2, %r9
	addq	$1, %r9
	movq	%r9, %r8
	andq	$-4, %r8
	leaq	(,%r8,4), %rcx
	movaps	, %xmm8 <vrecip+0x49>
	movq	%r8, %rdx
	movq	%rdi, %rax
	nop
.L5:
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
	jne	 .L5
	cmpq	%r8, %r9
	je	 .L4
.L3:
	movss	, %xmm0 <vrecip+0x146>
nopw	%cs:(%rax,%rax)
.L6:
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
	cmpq	%r10, %rcx
	jb	 .L6
.L4:
	cmpl	%esi, %ecx
	jge	 .L0
	movl	%ecx, %eax
	movl	%esi, %r11d
	movq	%r11, %r10
	subq	%rax, %r10
	cmpq	$4, %r10
	jb	 .L7
	movq	%r10, %r8
	andq	$-4, %r8
	leaq	-4(%r8), %rcx
	movq	%rcx, %r9
	shrq	$2, %r9
	addq	$1, %r9
	testq	%rcx, %rcx
	je	 .L8
	movabsq	$9223372036854775804, %rdx
	orq	$2, %rdx
	andq	%r9, %rdx
	leaq	(%rdi,%rax,4), %rcx
	addq	$16, %rcx
	xorl	%esi, %esi
	movaps	, %xmm0 <vrecip+0x1f1>
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L9:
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
	jne	 .L9
	testb	$1, %r9b
	je	 .L10
.L12:
	addq	%rax, %rsi
	movups	(%rdi,%rsi,4), %xmm0
	movaps	, %xmm1 <vrecip+0x23c>
	divps	%xmm0, %xmm1
	movups	%xmm1, (%rdi,%rsi,4)
.L10:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
.L7:
	movss	, %xmm0 <vrecip+0x253>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L11:
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %r11
	jne	 .L11
.L0:
	retq
.L8:
	xorl	%esi, %esi
	testb	$1, %r9b
	jne	 .L12
	jmp	 .L10