n_m_prod:
	.cfi_startproc
	movl	$1, %eax
	cmpl	%esi, %edi
	ja	 .L0
	leal	1(%rsi), %eax
	leal	1(%rdi), %r9d
	cmpl	%r9d, %eax
	cmoval	%eax, %r9d
	subl	%edi, %r9d
	movl	$1, %eax
	cmpl	$8, %r9d
	jb	 .L1
	movl	%r9d, %r8d
	andl	$-8, %r8d
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm6
	paddd	, %xmm6 <n_m_prod+0x45>
	leal	-8(%r8), %ecx
	movl	%ecx, %eax
	shrl	$3, %eax
	addl	$1, %eax
	movl	%eax, %edx
	andl	$3, %edx
	cmpl	$24, %ecx
	jae	 .L2
	movdqa	, %xmm1 <n_m_prod+0x63>
	movdqa	%xmm1, %xmm4
	jmp	 .L3
.L2:
	andl	$-4, %eax
	movdqa	, %xmm1 <n_m_prod+0x77>
	movdqa	, %xmm9 <n_m_prod+0x80>
	movdqa	, %xmm10 <n_m_prod+0x89>
	movdqa	, %xmm11 <n_m_prod+0x92>
	movdqa	, %xmm12 <n_m_prod+0x9b>
	movdqa	, %xmm13 <n_m_prod+0xa4>
	movdqa	, %xmm14 <n_m_prod+0xad>
	movdqa	, %xmm15 <n_m_prod+0xb6>
	movdqa	%xmm1, %xmm4
	nopw	(%rax,%rax)
.L4:
	movdqa	%xmm6, %xmm0
	paddd	, %xmm0 <n_m_prod+0xcc>
	pshufd	$245, %xmm1, %xmm5
	pshufd	$245, %xmm6, %xmm7
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm6, %xmm1
	pshufd	$245, %xmm4, %xmm5
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm5, %xmm2
	pmuludq	%xmm4, %xmm0
	movdqa	%xmm6, %xmm4
	paddd	%xmm9, %xmm4
	movdqa	%xmm6, %xmm5
	paddd	%xmm10, %xmm5
	pmuludq	%xmm4, %xmm1
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm7, %xmm4
	pmuludq	%xmm5, %xmm0
	pshufd	$245, %xmm5, %xmm5
	pmuludq	%xmm2, %xmm5
	movdqa	%xmm6, %xmm2
	paddd	%xmm11, %xmm2
	movdqa	%xmm6, %xmm7
	paddd	%xmm12, %xmm7
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm4, %xmm3
	pmuludq	%xmm1, %xmm2
	pshufd	$245, %xmm7, %xmm8
	pmuludq	%xmm5, %xmm8
	pmuludq	%xmm0, %xmm7
	movdqa	%xmm6, %xmm0
	paddd	%xmm13, %xmm0
	movdqa	%xmm6, %xmm5
	paddd	%xmm14, %xmm5
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm1
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	pmuludq	%xmm5, %xmm7
	pshufd	$232, %xmm7, %xmm4
	pshufd	$245, %xmm5, %xmm0
	pmuludq	%xmm8, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	paddd	%xmm15, %xmm6
	addl	$-4, %eax
	jne	 .L4
.L3:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm4, %xmm0
	testl	%edx, %edx
	je	 .L5
	movdqa	, %xmm2 <n_m_prod+0x1b5>
	movdqa	, %xmm3 <n_m_prod+0x1bd>
	nopl	(%rax)
.L6:
	movdqa	%xmm6, %xmm0
	paddd	%xmm2, %xmm0
	movdqa	%xmm6, %xmm5
	pmuludq	%xmm1, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pshufd	$245, %xmm1, %xmm1
	pshufd	$245, %xmm6, %xmm7
	pmuludq	%xmm1, %xmm7
	pshufd	$232, %xmm7, %xmm1
	punpckldq	%xmm1, %xmm5
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm3, %xmm6
	movdqa	%xmm5, %xmm1
	movdqa	%xmm0, %xmm4
	addl	$-1, %edx
	jne	 .L6
.L5:
	pshufd	$245, %xmm5, %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm5, %xmm0
	pshufd	$238, %xmm0, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$170, %xmm2, %xmm0
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpl	%r8d, %r9d
	je	 .L0
	addl	%edi, %r8d
	movl	%r8d, %edi
nopw	%cs:(%rax,%rax)
	nop
.L1:
	imull	%edi, %eax
	addl	$1, %edi
	cmpl	%esi, %edi
	jbe	 .L1
.L0:
	retq