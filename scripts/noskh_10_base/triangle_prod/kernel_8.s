triangle_prod:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jl	 .L0
	leal	-1(%rdi), %r8d
	cmpl	$8, %r8d
	jae	 .L1
	movl	$1, %eax
	movl	$2, %ecx
	jmp	 .L2
.L1:
	movl	%r8d, %ecx
	andl	$-8, %ecx
	leal	-8(%rcx), %edx
	movl	%edx, %esi
	shrl	$3, %esi
	addl	$1, %esi
	movl	%esi, %eax
	andl	$3, %eax
	cmpl	$24, %edx
	jae	 .L3
	movdqa	, %xmm1 <triangle_prod+0x4a>
	movdqa	, %xmm0 <triangle_prod+0x52>
	movdqa	%xmm1, %xmm4
	jmp	 .L4
.L3:
	andl	$-4, %esi
	movdqa	, %xmm1 <triangle_prod+0x66>
	movdqa	, %xmm0 <triangle_prod+0x6e>
	movdqa	, %xmm9 <triangle_prod+0x77>
	movdqa	, %xmm10 <triangle_prod+0x80>
	movdqa	, %xmm11 <triangle_prod+0x89>
	movdqa	, %xmm12 <triangle_prod+0x92>
	movdqa	, %xmm13 <triangle_prod+0x9b>
	movdqa	, %xmm14 <triangle_prod+0xa4>
	movdqa	, %xmm15 <triangle_prod+0xad>
	movdqa	%xmm1, %xmm4
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L5:
	movdqa	%xmm0, %xmm5
	paddd	, %xmm5 <triangle_prod+0xcc>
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
	addl	$-4, %esi
	jne	 .L5
.L4:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm4, %xmm6
	testl	%eax, %eax
	je	 .L6
	movdqa	, %xmm2 <triangle_prod+0x1b5>
	movdqa	, %xmm3 <triangle_prod+0x1bd>
	nopl	(%rax)
.L7:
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
	jne	 .L7
.L6:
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
	cmpl	%ecx, %r8d
	je	 .L0
	orl	$2, %ecx
.L2:
	addl	$1, %edi
nopw	%cs:(%rax,%rax)
	nop
.L8:
	imull	%ecx, %eax
	addl	$1, %ecx
	cmpl	%ecx, %edi
	jne	 .L8
.L0:
	retq