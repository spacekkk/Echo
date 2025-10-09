fact_fact:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jb	 .L0
	xorl	%eax, %eax
	movl	%edi, %r10d
	subl	$24, %r10d
	cmovbl	%eax, %r10d
	movl	$1, %eax
	cmpl	%edi, %r10d
	jae	 .L1
	cmpl	$24, %edi
	movl	$24, %r9d
	cmovbl	%edi, %r9d
	movl	$1, %eax
	movl	%edi, %esi
	cmpl	$8, %r9d
	jb	 .L2
	movl	%r9d, %r8d
	andl	$24, %r8d
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm6
	paddd	, %xmm6 <fact_fact+0x5f>
	leal	-8(%r8), %edx
	movl	%edx, %eax
	shrl	$3, %eax
	addl	$1, %eax
	movl	%eax, %esi
	andl	$3, %esi
	cmpl	$24, %edx
	jae	 .L3
	movdqa	, %xmm1 <fact_fact+0x7d>
	movdqa	%xmm1, %xmm4
	jmp	 .L4
.L3:
	andl	$-4, %eax
	movdqa	, %xmm1 <fact_fact+0x91>
	movdqa	, %xmm9 <fact_fact+0x9a>
	movdqa	, %xmm10 <fact_fact+0xa3>
	movdqa	, %xmm11 <fact_fact+0xac>
	movdqa	, %xmm12 <fact_fact+0xb5>
	movdqa	, %xmm13 <fact_fact+0xbe>
	movdqa	, %xmm14 <fact_fact+0xc7>
	movdqa	, %xmm15 <fact_fact+0xd0>
	movdqa	%xmm1, %xmm4
nopw	%cs:(%rax,%rax)
	nop
.L5:
	movdqa	%xmm6, %xmm0
	paddd	, %xmm0 <fact_fact+0xec>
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
	jne	 .L5
.L4:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm4, %xmm0
	testl	%esi, %esi
	je	 .L6
	movdqa	, %xmm2 <fact_fact+0x1d5>
	movdqa	, %xmm3 <fact_fact+0x1dd>
	nopl	(%rax)
.L7:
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
	addl	$-1, %esi
	jne	 .L7
.L6:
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
	je	 .L1
	movl	%edi, %esi
	subl	%r8d, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	imull	%esi, %eax
	addl	$-1, %esi
	cmpl	%r10d, %esi
	ja	 .L2
.L1:
	cmpl	$4, %r10d
	jb	 .L8
	xorl	%edx, %edx
	subl	$24, %edi
	cmovbl	%edx, %edi
	addl	$-4, %edi
	cmpl	$28, %edi
	jb	 .L9
	shrl	$2, %edi
	addl	$1, %edi
	movl	%edi, %edx
	andl	$-8, %edx
	leal	(,%rdx,4), %esi
	movd	%r10d, %xmm0
	subl	%esi, %r10d
	pshufd	$0, %xmm0, %xmm5
	paddd	, %xmm5 <fact_fact+0x2d0>
	movd	%eax, %xmm1
	movaps	, %xmm0 <fact_fact+0x2db>
	movss	%xmm1, %xmm0
	movdqa	, %xmm4 <fact_fact+0x2e7>
	movdqa	, %xmm8 <fact_fact+0x2f0>
	pcmpeqd	%xmm9, %xmm9
	movdqa	, %xmm10 <fact_fact+0x2fe>
	movdqa	, %xmm11 <fact_fact+0x307>
	movdqa	, %xmm12 <fact_fact+0x310>
	movdqa	, %xmm13 <fact_fact+0x319>
	movdqa	, %xmm14 <fact_fact+0x322>
	movdqa	, %xmm3 <fact_fact+0x32a>
	movl	%edx, %eax
	nopl	(%rax)
.L10:
	movdqa	%xmm5, %xmm1
	paddd	%xmm8, %xmm1
	pshufd	$245, %xmm0, %xmm6
	pshufd	$245, %xmm5, %xmm7
	pmuludq	%xmm6, %xmm7
	pshufd	$245, %xmm4, %xmm6
	pshufd	$245, %xmm1, %xmm2
	pmuludq	%xmm6, %xmm2
	movdqa	%xmm5, %xmm6
	paddd	%xmm9, %xmm6
	pmuludq	%xmm4, %xmm1
	movdqa	%xmm5, %xmm4
	paddd	%xmm10, %xmm4
	pmuludq	%xmm5, %xmm0
	pmuludq	%xmm6, %xmm0
	pshufd	$245, %xmm6, %xmm6
	pmuludq	%xmm7, %xmm6
	movdqa	%xmm5, %xmm7
	paddd	%xmm13, %xmm7
	pmuludq	%xmm4, %xmm1
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm2, %xmm4
	pshufd	$245, %xmm7, %xmm2
	pmuludq	%xmm6, %xmm2
	movdqa	%xmm5, %xmm6
	paddd	%xmm14, %xmm6
	pmuludq	%xmm7, %xmm0
	pshufd	$245, %xmm6, %xmm7
	pmuludq	%xmm4, %xmm7
	pmuludq	%xmm6, %xmm1
	movdqa	%xmm5, %xmm4
	paddd	%xmm11, %xmm4
	pmuludq	%xmm4, %xmm0
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm0, %xmm0
	pshufd	$232, %xmm4, %xmm2
	punpckldq	%xmm2, %xmm0
	movdqa	%xmm5, %xmm2
	paddd	%xmm12, %xmm2
	pmuludq	%xmm2, %xmm1
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm7, %xmm2
	pshufd	$232, %xmm1, %xmm4
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm4
	paddd	%xmm3, %xmm5
	addl	$-8, %eax
	jne	 .L10
	pshufd	$245, %xmm0, %xmm1
	pshufd	$245, %xmm4, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm0, %xmm4
	pshufd	$238, %xmm4, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$170, %xmm2, %xmm1
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%edx, %edi
	je	 .L8
.L9:
	movl	%r10d, %edx
	nopl	(%rax)
.L11:
	leal	-4(%rdx), %r10d
	leal	-1(%rdx), %esi
	leal	-2(%rdx), %edi
	leal	-3(%rdx), %ecx
	imull	%esi, %ecx
	imull	%edx, %eax
	imull	%edi, %eax
	imull	%ecx, %eax
	movl	%r10d, %edx
	cmpl	$3, %r10d
	ja	 .L11
.L8:
	cmpl	$2, %r10d
	jb	 .L0
	leal	-1(%r10), %edx
	cmpl	$8, %edx
	jb	 .L12
	movl	%edx, %r8d
	andl	$-8, %r8d
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm6
	paddd	, %xmm6 <fact_fact+0x492>
	movd	%eax, %xmm0
	movaps	, %xmm1 <fact_fact+0x49d>
	movss	%xmm0, %xmm1
	leal	-8(%r8), %esi
	movl	%esi, %edi
	shrl	$3, %edi
	addl	$1, %edi
	movl	%edi, %eax
	andl	$3, %eax
	cmpl	$24, %esi
	jae	 .L13
	movdqa	, %xmm2 <fact_fact+0x4bf>
	jmp	 .L14
.L13:
	andl	$-4, %edi
	movdqa	, %xmm2 <fact_fact+0x4cf>
	movdqa	, %xmm9 <fact_fact+0x4d8>
	movdqa	, %xmm10 <fact_fact+0x4e1>
	movdqa	, %xmm11 <fact_fact+0x4ea>
	movdqa	, %xmm12 <fact_fact+0x4f3>
	movdqa	, %xmm13 <fact_fact+0x4fc>
	movdqa	, %xmm14 <fact_fact+0x505>
	movdqa	, %xmm15 <fact_fact+0x50e>
	nop
.L15:
	movdqa	%xmm6, %xmm0
	paddd	, %xmm0 <fact_fact+0x51c>
	pshufd	$245, %xmm1, %xmm7
	pshufd	$245, %xmm6, %xmm3
	pmuludq	%xmm7, %xmm3
	pmuludq	%xmm6, %xmm1
	pshufd	$245, %xmm2, %xmm7
	pshufd	$245, %xmm0, %xmm4
	pmuludq	%xmm7, %xmm4
	pmuludq	%xmm2, %xmm0
	movdqa	%xmm6, %xmm2
	paddd	%xmm9, %xmm2
	movdqa	%xmm6, %xmm7
	paddd	%xmm10, %xmm7
	pmuludq	%xmm2, %xmm1
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	pmuludq	%xmm7, %xmm0
	pshufd	$245, %xmm7, %xmm3
	pmuludq	%xmm4, %xmm3
	movdqa	%xmm6, %xmm4
	paddd	%xmm11, %xmm4
	movdqa	%xmm6, %xmm7
	paddd	%xmm12, %xmm7
	pshufd	$245, %xmm4, %xmm5
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm1, %xmm4
	pshufd	$245, %xmm7, %xmm8
	pmuludq	%xmm3, %xmm8
	pmuludq	%xmm0, %xmm7
	movdqa	%xmm6, %xmm0
	paddd	%xmm13, %xmm0
	movdqa	%xmm6, %xmm3
	paddd	%xmm14, %xmm3
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm1
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm5, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	pmuludq	%xmm3, %xmm7
	pshufd	$232, %xmm7, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm8, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm15, %xmm6
	addl	$-4, %edi
	jne	 .L15
.L14:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm2, %xmm0
	testl	%eax, %eax
	je	 .L16
	movdqa	, %xmm3 <fact_fact+0x605>
	movdqa	, %xmm4 <fact_fact+0x60d>
	nopl	(%rax)
.L17:
	movdqa	%xmm6, %xmm0
	paddd	%xmm3, %xmm0
	movdqa	%xmm6, %xmm5
	pmuludq	%xmm1, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pshufd	$245, %xmm1, %xmm1
	pshufd	$245, %xmm6, %xmm7
	pmuludq	%xmm1, %xmm7
	pshufd	$232, %xmm7, %xmm1
	punpckldq	%xmm1, %xmm5
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm4, %xmm6
	movdqa	%xmm5, %xmm1
	movdqa	%xmm0, %xmm2
	addl	$-1, %eax
	jne	 .L17
.L16:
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
	cmpl	%r8d, %edx
	je	 .L0
	subl	%r8d, %r10d
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L12:
	imull	%r10d, %eax
	addl	$-1, %r10d
	cmpl	$1, %r10d
	ja	 .L12
.L0:
	retq