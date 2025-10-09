fact_fact:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$3, %edi
	jl	 .L0
	xorl	%eax, %eax
	movl	%edi, %ecx
	subl	$3, %ecx
	cmovbl	%eax, %ecx
	addl	$1, %ecx
	movl	$1, %eax
	cmpl	$8, %ecx
	jb	 .L1
	movl	%ecx, %r8d
	andl	$-8, %r8d
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm6
	paddd	, %xmm6 <fact_fact+0x41>
	leal	-8(%r8), %edx
	movl	%edx, %esi
	shrl	$3, %esi
	addl	$1, %esi
	movl	%esi, %eax
	andl	$3, %eax
	cmpl	$24, %edx
	jae	 .L2
	movdqa	, %xmm1 <fact_fact+0x5f>
	movdqa	%xmm1, %xmm4
	jmp	 .L3
.L2:
	andl	$-4, %esi
	movdqa	, %xmm1 <fact_fact+0x73>
	movdqa	, %xmm9 <fact_fact+0x7c>
	movdqa	, %xmm10 <fact_fact+0x85>
	movdqa	, %xmm11 <fact_fact+0x8e>
	movdqa	, %xmm12 <fact_fact+0x97>
	movdqa	, %xmm13 <fact_fact+0xa0>
	movdqa	, %xmm14 <fact_fact+0xa9>
	movdqa	, %xmm15 <fact_fact+0xb2>
	movdqa	%xmm1, %xmm4
nopw	%cs:(%rax,%rax)
.L4:
	movdqa	%xmm6, %xmm0
	paddd	, %xmm0 <fact_fact+0xcc>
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
	addl	$-4, %esi
	jne	 .L4
.L3:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm4, %xmm0
	testl	%eax, %eax
	je	 .L5
	movdqa	, %xmm2 <fact_fact+0x1b5>
	movdqa	, %xmm3 <fact_fact+0x1bd>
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
	addl	$-1, %eax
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
	cmpl	%r8d, %ecx
	je	 .L0
	subl	%r8d, %edi
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L1:
	imull	%edi, %eax
	leal	-1(%rdi), %ecx
	cmpl	$3, %edi
	movl	%ecx, %edi
	ja	 .L1
.L0:
	retq