prod_n_squared:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jb	 .L0
	leal	-1(%rdi), %ecx
	movl	$1, %eax
	movl	$1, %edx
	cmpl	$8, %ecx
	jb	 .L1
	movl	%ecx, %eax
	andl	$-8, %eax
	leal	-8(%rax), %esi
	movl	%esi, %edx
	shrl	$3, %edx
	addl	$1, %edx
	testl	%esi, %esi
	je	 .L2
	movl	%edx, %esi
	andl	$-2, %esi
	movdqa	, %xmm0 <prod_n_squared+0x49>
	movdqa	, %xmm4 <prod_n_squared+0x51>
	movdqa	, %xmm8 <prod_n_squared+0x5a>
	movdqa	, %xmm9 <prod_n_squared+0x63>
	movdqa	, %xmm10 <prod_n_squared+0x6c>
	movdqa	, %xmm11 <prod_n_squared+0x75>
	movdqa	%xmm0, %xmm1
	nopl	(%rax)
.L3:
	movdqa	%xmm4, %xmm2
	paddd	%xmm8, %xmm2
	pshufd	$245, %xmm0, %xmm3
	pshufd	$245, %xmm4, %xmm5
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm4, %xmm0
	pshufd	$245, %xmm1, %xmm7
	pshufd	$245, %xmm2, %xmm6
	pmuludq	%xmm6, %xmm7
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm4, %xmm0
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm6, %xmm7
	movdqa	%xmm4, %xmm2
	paddd	%xmm9, %xmm2
	movdqa	%xmm4, %xmm5
	paddd	%xmm10, %xmm5
	pshufd	$245, %xmm2, %xmm6
	pmuludq	%xmm6, %xmm3
	pmuludq	%xmm2, %xmm0
	pshufd	$245, %xmm5, %xmm12
	pmuludq	%xmm12, %xmm7
	pmuludq	%xmm5, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm6, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm5, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm12, %xmm7
	pshufd	$232, %xmm7, %xmm2
	punpckldq	%xmm2, %xmm1
	paddd	%xmm11, %xmm4
	addl	$-2, %esi
	jne	 .L3
	testb	$1, %dl
	je	 .L4
.L6:
	movdqa	, %xmm2 <prod_n_squared+0x133>
	paddd	%xmm4, %xmm2
	pshufd	$245, %xmm0, %xmm3
	pshufd	$245, %xmm4, %xmm5
	pmuludq	%xmm5, %xmm3
	pmuludq	%xmm4, %xmm0
	pshufd	$245, %xmm1, %xmm6
	pshufd	$245, %xmm2, %xmm7
	pmuludq	%xmm7, %xmm6
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm0
	pmuludq	%xmm2, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm7, %xmm6
	pshufd	$232, %xmm6, %xmm2
	punpckldq	%xmm2, %xmm1
.L4:
	pshufd	$245, %xmm0, %xmm2
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$170, %xmm3, %xmm1
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %edx
	cmpl	%eax, %ecx
	je	 .L5
	orl	$1, %eax
	nopw	(%rax,%rax)
.L1:
	imull	%eax, %edx
	imull	%eax, %edx
	addl	$1, %eax
	cmpl	%eax, %edi
	jne	 .L1
.L5:
	movl	%edx, %eax
.L0:
	retq
.L2:
	movdqa	, %xmm0 <prod_n_squared+0x1d8>
	movdqa	, %xmm4 <prod_n_squared+0x1e0>
	movdqa	%xmm0, %xmm1
	testb	$1, %dl
	jne	 .L6
	jmp	 .L4