prod_n_squared:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jl	 .L0
	movl	$1, %ecx
	movl	$1, %eax
	cmpl	$8, %edi
	jb	 .L1
	movl	%edi, %ecx
	andl	$-8, %ecx
	leal	-8(%rcx), %edx
	movl	%edx, %eax
	shrl	$3, %eax
	addl	$1, %eax
	testl	%edx, %edx
	je	 .L2
	movl	%eax, %edx
	andl	$-2, %edx
	movdqa	, %xmm0 <prod_n_squared+0x46>
	movdqa	, %xmm4 <prod_n_squared+0x4e>
	movdqa	, %xmm8 <prod_n_squared+0x57>
	movdqa	, %xmm9 <prod_n_squared+0x60>
	movdqa	, %xmm10 <prod_n_squared+0x69>
	movdqa	, %xmm11 <prod_n_squared+0x72>
	movdqa	%xmm0, %xmm1
nopw	%cs:(%rax,%rax)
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
	addl	$-2, %edx
	jne	 .L3
	testb	$1, %al
	je	 .L4
.L6:
	movdqa	, %xmm2 <prod_n_squared+0x132>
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
	movd	%xmm1, %eax
	cmpl	%edi, %ecx
	je	 .L0
	orl	$1, %ecx
.L1:
	addl	$1, %edi
	nopl	(%rax)
.L5:
	imull	%ecx, %eax
	imull	%ecx, %eax
	addl	$1, %ecx
	cmpl	%ecx, %edi
	jne	 .L5
.L0:
	retq
.L2:
	movdqa	, %xmm0 <prod_n_squared+0x1d6>
	movdqa	, %xmm4 <prod_n_squared+0x1de>
	movdqa	%xmm0, %xmm1
	testb	$1, %al
	jne	 .L6
	jmp	 .L4