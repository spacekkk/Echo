n_m_prod:
	.cfi_startproc
	movl	%esi, %ecx
	subl	%edi, %ecx
	movl	$1, %eax
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$7, %ecx
	ja	 .L1
	cmpl	%edi, %esi
	jle	 .L0
	movl	$1, %eax
	cmpl	$8, %ecx
	jb	 .L2
	movl	%ecx, %r8d
	andl	$-8, %r8d
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm6
	paddd	, %xmm6 <n_m_prod+0x44>
	leal	-8(%r8), %r9d
	movl	%r9d, %eax
	shrl	$3, %eax
	addl	$1, %eax
	movl	%eax, %edx
	andl	$3, %edx
	cmpl	$24, %r9d
	jae	 .L3
	movdqa	, %xmm1 <n_m_prod+0x68>
	movdqa	%xmm1, %xmm4
	jmp	 .L4
.L1:
	andl	$7, %ecx
	movl	%esi, %r10d
	subl	%ecx, %r10d
	movl	$1, %eax
	cmpl	%edi, %r10d
	jle	 .L5
	leal	8(%rdi), %eax
	cmpl	%eax, %r10d
	cmovgl	%r10d, %eax
	movl	%edi, %r8d
	notl	%r8d
	addl	%eax, %r8d
	movl	$1, %eax
	cmpl	$24, %r8d
	jae	 .L6
	movl	%edi, %ecx
	jmp	 .L7
.L5:
	movl	%edi, %ecx
	jmp	 .L8
.L6:
	shrl	$3, %r8d
	addl	$1, %r8d
	movl	%r8d, %r9d
	andl	$-4, %r9d
	leal	(%rdi,%r9,8), %ecx
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm1
	paddd	, %xmm1 <n_m_prod+0xd4>
	movdqa	, %xmm0 <n_m_prod+0xdc>
	pcmpeqd	%xmm8, %xmm8
	movdqa	, %xmm9 <n_m_prod+0xea>
	movdqa	, %xmm10 <n_m_prod+0xf3>
	movdqa	, %xmm11 <n_m_prod+0xfc>
	movdqa	, %xmm12 <n_m_prod+0x105>
	movdqa	, %xmm7 <n_m_prod+0x10d>
	movdqa	, %xmm2 <n_m_prod+0x115>
	movdqa	, %xmm3 <n_m_prod+0x11d>
	movl	%r9d, %eax
.L9:
	movdqa	%xmm1, %xmm4
	psubd	%xmm8, %xmm4
	pshufd	$245, %xmm0, %xmm5
	pshufd	$245, %xmm1, %xmm6
	pmuludq	%xmm5, %xmm6
	movdqa	%xmm1, %xmm5
	paddd	%xmm9, %xmm5
	pmuludq	%xmm1, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm6, %xmm4
	pshufd	$245, %xmm5, %xmm6
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm1, %xmm4
	paddd	%xmm10, %xmm4
	pmuludq	%xmm5, %xmm0
	movdqa	%xmm1, %xmm5
	paddd	%xmm11, %xmm5
	pmuludq	%xmm4, %xmm0
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm6, %xmm4
	pshufd	$245, %xmm5, %xmm6
	pmuludq	%xmm4, %xmm6
	movdqa	%xmm1, %xmm4
	paddd	%xmm12, %xmm4
	pmuludq	%xmm5, %xmm0
	movdqa	%xmm1, %xmm5
	paddd	%xmm7, %xmm5
	pmuludq	%xmm4, %xmm0
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm6, %xmm4
	pshufd	$245, %xmm5, %xmm6
	pmuludq	%xmm4, %xmm6
	pmuludq	%xmm5, %xmm0
	movdqa	%xmm1, %xmm4
	paddd	%xmm2, %xmm4
	pmuludq	%xmm4, %xmm0
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm6, %xmm4
	pshufd	$232, %xmm0, %xmm0
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm0
	paddd	%xmm3, %xmm1
	addl	$-4, %eax
	jne	 .L9
	pshufd	$238, %xmm0, %xmm1
	pshufd	$255, %xmm0, %xmm2
	pshufd	$245, %xmm0, %xmm3
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm3, %xmm1
	movd	%xmm1, %eax
	cmpl	%r9d, %r8d
	je	 .L8
	nopl	(%rax)
.L7:
	leal	1(%rcx), %edi
	leal	2(%rcx), %edx
	imull	%edi, %edx
	leal	3(%rcx), %r8d
	leal	4(%rcx), %edi
	imull	%edx, %edi
	leal	5(%rcx), %r9d
	leal	6(%rcx), %edx
	imull	%edi, %edx
	leal	7(%rcx), %edi
	imull	%ecx, %eax
	imull	%r8d, %eax
	imull	%r9d, %eax
	imull	%edi, %eax
	imull	%edx, %eax
	addl	$8, %ecx
	cmpl	%r10d, %ecx
	jl	 .L7
.L8:
	cmpl	%esi, %ecx
	jge	 .L0
	movl	%esi, %r9d
	subl	%ecx, %r9d
	cmpl	$8, %r9d
	jb	 .L10
	movl	%r9d, %r8d
	andl	$-8, %r8d
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm6
	paddd	, %xmm6 <n_m_prod+0x279>
	movd	%eax, %xmm0
	movaps	, %xmm1 <n_m_prod+0x284>
	movss	%xmm0, %xmm1
	leal	-8(%r8), %edx
	movl	%edx, %eax
	shrl	$3, %eax
	addl	$1, %eax
	movl	%eax, %edi
	andl	$3, %edi
	cmpl	$24, %edx
	jae	 .L11
	movdqa	, %xmm2 <n_m_prod+0x2aa>
	jmp	 .L12
.L3:
	andl	$-4, %eax
	movdqa	, %xmm1 <n_m_prod+0x2ba>
	movdqa	, %xmm9 <n_m_prod+0x2c3>
	movdqa	, %xmm10 <n_m_prod+0x2cc>
	movdqa	, %xmm11 <n_m_prod+0x2d5>
	movdqa	, %xmm12 <n_m_prod+0x2de>
	movdqa	, %xmm13 <n_m_prod+0x2e7>
	movdqa	, %xmm14 <n_m_prod+0x2f0>
	movdqa	, %xmm15 <n_m_prod+0x2f9>
	movdqa	%xmm1, %xmm4
	nopl	(%rax)
.L13:
	movdqa	%xmm6, %xmm0
	paddd	, %xmm0 <n_m_prod+0x30c>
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
	jne	 .L13
.L4:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm4, %xmm0
	testl	%edx, %edx
	je	 .L14
	movdqa	, %xmm2 <n_m_prod+0x3f5>
	movdqa	, %xmm3 <n_m_prod+0x3fd>
	nopl	(%rax)
.L15:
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
	jne	 .L15
.L14:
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
	addl	%edi, %r8d
	movl	%r8d, %edi
	nopl	(%rax,%rax)
.L2:
	imull	%edi, %eax
	addl	$1, %edi
	cmpl	%edi, %esi
	jne	 .L2
	jmp	 .L0
.L11:
	andl	$-4, %eax
	movdqa	, %xmm2 <n_m_prod+0x4ba>
	movdqa	, %xmm9 <n_m_prod+0x4c3>
	movdqa	, %xmm10 <n_m_prod+0x4cc>
	movdqa	, %xmm11 <n_m_prod+0x4d5>
	movdqa	, %xmm12 <n_m_prod+0x4de>
	movdqa	, %xmm13 <n_m_prod+0x4e7>
	movdqa	, %xmm14 <n_m_prod+0x4f0>
	movdqa	, %xmm15 <n_m_prod+0x4f9>
	nopl	(%rax)
.L16:
	movdqa	%xmm6, %xmm0
	paddd	, %xmm0 <n_m_prod+0x50c>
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
	addl	$-4, %eax
	jne	 .L16
.L12:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm2, %xmm0
	testl	%edi, %edi
	je	 .L17
	movdqa	, %xmm3 <n_m_prod+0x5f5>
	movdqa	, %xmm4 <n_m_prod+0x5fd>
	nopl	(%rax)
.L18:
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
	addl	$-1, %edi
	jne	 .L18
.L17:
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
	addl	%r8d, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L10:
	imull	%ecx, %eax
	addl	$1, %ecx
	cmpl	%ecx, %esi
	jne	 .L10
.L0:
	retq