vrecip:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r10d
	andl	$3, %r10d
	andl	$-4, %esi
	je	 .L1
	movl	%esi, %r11d
	leaq	-1(%r11), %r8
	cmpq	$12, %r8
	jae	 .L2
	xorl	%edx, %edx
	jmp	 .L3
.L2:
	shrq	$2, %r8
	addq	$1, %r8
	movq	%r8, %r9
	andq	$-4, %r9
	leaq	(,%r9,4), %rdx
	movaps	, %xmm8 <vrecip+0x4b>
	movq	%r9, %rax
	movq	%rdi, %rcx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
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
	addq	$-4, %rax
	jne	 .L4
	cmpq	%r9, %r8
	je	 .L1
.L3:
	movss	, %xmm0 <vrecip+0x156>
nopw	%cs:(%rax,%rax)
.L5:
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rdx,4), %xmm1
	movss	%xmm1, (%rdi,%rdx,4)
	movaps	%xmm0, %xmm1
	divss	4(%rdi,%rdx,4), %xmm1
	movss	%xmm1, 4(%rdi,%rdx,4)
	movaps	%xmm0, %xmm1
	divss	8(%rdi,%rdx,4), %xmm1
	movss	%xmm1, 8(%rdi,%rdx,4)
	movaps	%xmm0, %xmm1
	divss	12(%rdi,%rdx,4), %xmm1
	movss	%xmm1, 12(%rdi,%rdx,4)
	addq	$4, %rdx
	cmpq	%r11, %rdx
	jb	 .L5
.L1:
	testl	%r10d, %r10d
	je	 .L0
	movslq	%esi, %rax
	movss	, %xmm0 <vrecip+0x1b3>
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rax,4), %xmm1
	movss	%xmm1, (%rdi,%rax,4)
	cmpl	$2, %r10d
	jb	 .L0
	shlq	$2, %rax
	movq	%rax, %rcx
	orq	$4, %rcx
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rcx), %xmm1
	movss	%xmm1, (%rdi,%rcx)
	cmpl	$3, %r10d
	jne	 .L0
	orq	$8, %rax
	divss	(%rdi,%rax), %xmm0
	movss	%xmm0, (%rdi,%rax)
.L0:
	retq