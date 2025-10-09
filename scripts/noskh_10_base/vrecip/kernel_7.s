vrecip:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	andl	$-4, %r8d
	cmpl	$4, %esi
	jb	 .L1
	movl	%esi, %ecx
	shrl	$2, %ecx
	cmpl	$16, %esi
	jae	 .L2
	xorl	%edx, %edx
	jmp	 .L3
.L2:
	movl	%ecx, %edx
	andl	$-4, %edx
	movl	%esi, %r9d
	andl	$-16, %r9d
	shlq	$2, %r9
	xorl	%eax, %eax
	movaps	, %xmm8 <vrecip+0x43>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movups	(%rdi,%rax), %xmm0
	movups	16(%rdi,%rax), %xmm1
	movups	32(%rdi,%rax), %xmm3
	movups	48(%rdi,%rax), %xmm4
	movaps	%xmm4, %xmm5
	movlhps	%xmm3, %xmm5
	movaps	%xmm0, %xmm6
	unpcklps	%xmm1, %xmm6
	shufps	$36, %xmm5, %xmm6
	movaps	%xmm3, %xmm5
	unpcklps	%xmm4, %xmm5
	movaps	%xmm1, %xmm7
	shufps	$17, %xmm0, %xmm7
	shufps	$226, %xmm5, %xmm7
	movaps	%xmm4, %xmm5
	unpckhpd	%xmm3, %xmm5
	movaps	%xmm0, %xmm2
	unpckhps	%xmm1, %xmm2
	shufps	$36, %xmm5, %xmm2
	unpckhps	%xmm4, %xmm3
	shufps	$51, %xmm0, %xmm1
	shufps	$226, %xmm3, %xmm1
	movaps	%xmm8, %xmm0
	divps	%xmm6, %xmm0
	movaps	%xmm8, %xmm3
	divps	%xmm7, %xmm3
	movaps	%xmm8, %xmm4
	divps	%xmm2, %xmm4
	movaps	%xmm8, %xmm2
	divps	%xmm1, %xmm2
	movaps	%xmm4, %xmm1
	unpcklps	%xmm2, %xmm1
	movaps	%xmm3, %xmm5
	shufps	$17, %xmm0, %xmm5
	shufps	$226, %xmm1, %xmm5
	movaps	%xmm2, %xmm1
	movlhps	%xmm4, %xmm1
	movaps	%xmm0, %xmm6
	unpcklps	%xmm3, %xmm6
	shufps	$36, %xmm1, %xmm6
	movaps	%xmm4, %xmm1
	unpckhps	%xmm2, %xmm1
	movaps	%xmm3, %xmm7
	shufps	$51, %xmm0, %xmm7
	shufps	$226, %xmm1, %xmm7
	unpckhpd	%xmm4, %xmm2
	unpckhps	%xmm3, %xmm0
	shufps	$36, %xmm2, %xmm0
	movups	%xmm0, 32(%rdi,%rax)
	movups	%xmm7, 48(%rdi,%rax)
	movups	%xmm6, (%rdi,%rax)
	movups	%xmm5, 16(%rdi,%rax)
	addq	$64, %rax
	cmpq	%rax, %r9
	jne	 .L4
	cmpq	%rcx, %rdx
	je	 .L1
.L3:
	subq	%rdx, %rcx
	shlq	$4, %rdx
	addq	%rdi, %rdx
	movaps	, %xmm0 <vrecip+0x12f>
	nop
.L5:
	movups	(%rdx), %xmm1
	movaps	%xmm0, %xmm2
	divps	%xmm1, %xmm2
	movups	%xmm2, (%rdx)
	addq	$16, %rdx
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
	movaps	, %xmm0 <vrecip+0x19c>
	nopl	(%rax)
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
	movaps	, %xmm1 <vrecip+0x1dc>
	divps	%xmm0, %xmm1
	movups	%xmm1, (%rdi,%rsi,4)
.L9:
	cmpq	%r8, %r10
	je	 .L0
	addq	%r8, %rax
.L6:
	movss	, %xmm0 <vrecip+0x1f3>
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