triangle_prod:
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
	leal	-8(%rcx), %esi
	movl	%esi, %edx
	shrl	$3, %edx
	addl	$1, %edx
	movl	%edx, %eax
	andl	$3, %eax
	cmpl	$24, %esi
	jae	 .L2
	movdqa	, %xmm1 <triangle_prod+0x43>
	movdqa	, %xmm0 <triangle_prod+0x4b>
	movdqa	%xmm1, %xmm4
	jmp	 .L3
.L2:
	andl	$-4, %edx
	movdqa	, %xmm1 <triangle_prod+0x5f>
	movdqa	, %xmm0 <triangle_prod+0x67>
	movdqa	, %xmm9 <triangle_prod+0x70>
	movdqa	, %xmm10 <triangle_prod+0x79>
	movdqa	, %xmm11 <triangle_prod+0x82>
	movdqa	, %xmm12 <triangle_prod+0x8b>
	movdqa	, %xmm13 <triangle_prod+0x94>
	movdqa	, %xmm14 <triangle_prod+0x9d>
	movdqa	, %xmm15 <triangle_prod+0xa6>
	movdqa	%xmm1, %xmm4
	nopw	(%rax,%rax)
.L4:
	movdqa	%xmm0, %xmm5
	paddd	, %xmm5 <triangle_prod+0xbc>
	pshufd	$245, %xmm1, %xmm6
	pshufd	$245, %xmm0, %xmm7
	pmuludq	%xmm6, %xmm7
	pmuludq	%xmm0, %xmm1
	pshufd	$245, %xmm4, %xmm6
	pshufd	$245, %xmm5, %xmm2
	pmuludq	%xmm6, %xmm2
	pmuludq	%xmm4, %xmm5
	movdqa	%xmm0, %xmm4
	paddd	%xmm9, %xmm4
	movdqa	%xmm0, %xmm6
	paddd	%xmm10, %xmm6
	pmuludq	%xmm4, %xmm1
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm7, %xmm4
	pmuludq	%xmm6, %xmm5
	pshufd	$245, %xmm6, %xmm6
	pmuludq	%xmm2, %xmm6
	movdqa	%xmm0, %xmm2
	paddd	%xmm11, %xmm2
	movdqa	%xmm0, %xmm7
	paddd	%xmm12, %xmm7
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm4, %xmm3
	pmuludq	%xmm1, %xmm2
	pshufd	$245, %xmm7, %xmm8
	pmuludq	%xmm6, %xmm8
	pmuludq	%xmm5, %xmm7
	movdqa	%xmm0, %xmm4
	paddd	%xmm13, %xmm4
	movdqa	%xmm0, %xmm5
	paddd	%xmm14, %xmm5
	pmuludq	%xmm4, %xmm2
	pshufd	$232, %xmm2, %xmm1
	pshufd	$245, %xmm4, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pmuludq	%xmm5, %xmm7
	pshufd	$232, %xmm7, %xmm4
	pshufd	$245, %xmm5, %xmm2
	pmuludq	%xmm8, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	paddd	%xmm15, %xmm0
	addl	$-4, %edx
	jne	 .L4
.L3:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm4, %xmm6
	testl	%eax, %eax
	je	 .L5
	movdqa	, %xmm2 <triangle_prod+0x1a5>
	movdqa	, %xmm3 <triangle_prod+0x1ad>
	nopl	(%rax)
.L6:
	movdqa	%xmm0, %xmm6
	paddd	%xmm2, %xmm6
	movdqa	%xmm0, %xmm5
	pmuludq	%xmm1, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pshufd	$245, %xmm1, %xmm1
	pshufd	$245, %xmm0, %xmm7
	pmuludq	%xmm1, %xmm7
	pshufd	$232, %xmm7, %xmm1
	punpckldq	%xmm1, %xmm5
	pshufd	$245, %xmm6, %xmm1
	pmuludq	%xmm4, %xmm6
	pshufd	$232, %xmm6, %xmm6
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm1
	punpckldq	%xmm1, %xmm6
	paddd	%xmm3, %xmm0
	movdqa	%xmm5, %xmm1
	movdqa	%xmm6, %xmm4
	addl	$-1, %eax
	jne	 .L6
.L5:
	pshufd	$245, %xmm5, %xmm0
	pshufd	$245, %xmm6, %xmm1
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm5, %xmm6
	pshufd	$238, %xmm6, %xmm0
	pmuludq	%xmm6, %xmm0
	pshufd	$170, %xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm0, %xmm2
	movd	%xmm2, %eax
	cmpl	%edi, %ecx
	je	 .L0
	orl	$1, %ecx
.L1:
	addl	$1, %edi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	imull	%ecx, %eax
	addl	$1, %ecx
	cmpl	%ecx, %edi
	jne	 .L7
.L0:
	retq