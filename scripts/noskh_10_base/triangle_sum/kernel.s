triangle_sum:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	$2, %edi
	jl	 .L0
	leal	-3(%rdi), %r9d
	cmpl	$-1, %r9d
	je	 .L0
	addl	$-2, %edi
	cmpl	$8, %edi
	jae	 .L1
	movl	$1, %r10d
	xorl	%r8d, %r8d
	movl	$4294967295, %r11d
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movl	%edi, %r8d
	andl	$-8, %r8d
	leal	-1(%r8), %r11d
	leal	(%r8,%r8), %r10d
	addl	$1, %r10d
	pxor	%xmm0, %xmm0
	movdqa	, %xmm14 <triangle_sum+0x57>
	movdqa	, %xmm4 <triangle_sum+0x5f>
	movdqa	, %xmm6 <triangle_sum+0x67>
	movdqa	, %xmm9 <triangle_sum+0x70>
	movdqa	, %xmm10 <triangle_sum+0x79>
	movdqa	, %xmm8 <triangle_sum+0x82>
	movl	%r8d, %eax
	pxor	%xmm7, %xmm7
	nopl	(%rax)
.L3:
	movdqa	%xmm6, %xmm3
	paddd	%xmm9, %xmm3
	movdqa	%xmm4, %xmm2
	paddd	%xmm9, %xmm2
	paddd	%xmm14, %xmm7
	pshufd	$254, %xmm4, %xmm5
	pshufd	$212, %xmm4, %xmm11
	pshufd	$254, %xmm2, %xmm12
	pshufd	$212, %xmm2, %xmm13
	pshufd	$254, %xmm6, %xmm2
	pmuludq	%xmm5, %xmm2
	pshufd	$212, %xmm6, %xmm5
	pmuludq	%xmm11, %xmm5
	pshufd	$254, %xmm3, %xmm1
	pmuludq	%xmm12, %xmm1
	pshufd	$212, %xmm3, %xmm3
	pmuludq	%xmm13, %xmm3
	psrlq	$1, %xmm2
	psrlq	$1, %xmm5
	shufps	$136, %xmm2, %xmm5
	psrlq	$1, %xmm1
	psrlq	$1, %xmm3
	shufps	$136, %xmm1, %xmm3
	paddd	%xmm14, %xmm0
	paddd	%xmm5, %xmm0
	paddd	%xmm10, %xmm7
	paddd	%xmm3, %xmm7
	paddd	%xmm10, %xmm6
	paddd	%xmm10, %xmm4
	paddd	%xmm8, %xmm14
	addl	$-8, %eax
	jne	 .L3
	paddd	%xmm0, %xmm7
	pshufd	$238, %xmm7, %xmm0
	paddd	%xmm7, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%r8d, %edi
	je	 .L0
.L2:
	leal	-2(%r10), %edi
	movl	%r8d, %edx
	movabsq	$8589934591, %rcx
	addq	%rdx, %rcx
	leal	-1(%r11), %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	movl	%eax, %r8d
	movl	%r11d, %eax
	imulq	%rdx, %rax
	shrq	%rax
	addl	%r10d, %eax
	addl	%r8d, %eax
	addl	$2, %r10d
	addl	$1, %r11d
	addl	$2, %edi
	addq	$1, %rcx
	addl	$1, %esi
	addq	$1, %rdx
	cmpl	%r11d, %r9d
	jne	 .L4
	movl	%esi, %eax
	imulq	%rax, %rcx
	shrq	%rcx
	addl	%ecx, %edi
	addl	%r8d, %edi
	movl	%edi, %eax
.L0:
	retq