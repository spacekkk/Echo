triangle_prod:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jl	 .L0
	movl	$1, %ecx
	xorl	%edx, %edx
	movl	$4294967288, %r10d
	movdqa	, %xmm13 <triangle_prod+0x24>
	movdqa	, %xmm4 <triangle_prod+0x2c>
	movdqa	, %xmm9 <triangle_prod+0x35>
	movdqa	, %xmm14 <triangle_prod+0x3e>
	movdqa	, %xmm15 <triangle_prod+0x47>
	movdqa	, %xmm3 <triangle_prod+0x4f>
	movdqa	, %xmm11 <triangle_prod+0x58>
	movl	$1, %eax
	jmp	 .L1
.L9:
	movdqa	, %xmm3 <triangle_prod+0x67>
	nopw	(%rax,%rax)
.L2:
	addl	$1, %ecx
	addl	$1, %edx
	addl	$1, %r10d
	cmpl	%edi, %ecx
	je	 .L0
.L1:
	cmpl	$2, %ecx
	jb	 .L2
	movl	$1, %esi
	cmpl	$8, %edx
	jb	 .L3
	movl	%r10d, %r8d
	shrl	$3, %r8d
	leal	-8(%rdx), %esi
	movl	%esi, %r9d
	shrl	$3, %r9d
	addl	$1, %r9d
	movd	%eax, %xmm2
	movaps	, %xmm1 <triangle_prod+0xb5>
	movss	%xmm2, %xmm1
	cmpl	$24, %esi
	jae	 .L4
	movdqa	, %xmm10 <triangle_prod+0xc7>
	movdqa	, %xmm2 <triangle_prod+0xcf>
	jmp	 .L5
.L4:
	leal	1(%r8), %eax
	andl	$-4, %eax
	movdqa	, %xmm10 <triangle_prod+0xe4>
	movdqa	, %xmm2 <triangle_prod+0xec>
	movdqa	%xmm3, %xmm12
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L6:
	movdqa	%xmm10, %xmm6
	paddd	, %xmm6 <triangle_prod+0x10d>
	pshufd	$245, %xmm1, %xmm7
	pshufd	$245, %xmm10, %xmm8
	pmuludq	%xmm7, %xmm8
	pmuludq	%xmm10, %xmm1
	pshufd	$245, %xmm2, %xmm7
	movdqa	%xmm9, %xmm0
	pshufd	$245, %xmm6, %xmm9
	pmuludq	%xmm7, %xmm9
	pmuludq	%xmm2, %xmm6
	movdqa	%xmm10, %xmm2
	paddd	%xmm13, %xmm2
	movdqa	%xmm10, %xmm7
	paddd	%xmm4, %xmm7
	pmuludq	%xmm2, %xmm1
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm8, %xmm2
	pmuludq	%xmm7, %xmm6
	pshufd	$245, %xmm7, %xmm7
	pmuludq	%xmm9, %xmm7
	movdqa	%xmm0, %xmm9
	movdqa	%xmm10, %xmm5
	paddd	%xmm0, %xmm5
	movdqa	%xmm10, %xmm0
	paddd	%xmm14, %xmm0
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm1, %xmm5
	movdqa	%xmm4, %xmm8
	pshufd	$245, %xmm0, %xmm4
	pmuludq	%xmm7, %xmm4
	pmuludq	%xmm6, %xmm0
	movdqa	%xmm10, %xmm2
	paddd	%xmm15, %xmm2
	movdqa	%xmm10, %xmm6
	paddd	%xmm12, %xmm6
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm1
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pmuludq	%xmm6, %xmm0
	pshufd	$232, %xmm0, %xmm2
	pshufd	$245, %xmm6, %xmm0
	pmuludq	%xmm4, %xmm0
	movdqa	%xmm8, %xmm4
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm11, %xmm10
	addl	$-4, %eax
	jne	 .L6
.L5:
	movl	%edx, %esi
	andl	$-8, %esi
	movdqa	%xmm1, %xmm6
	movdqa	%xmm2, %xmm7
	testb	$3, %r9b
	movdqa	, %xmm5 <triangle_prod+0x217>
	je	 .L7
	addb	$1, %r8b
	movzbl	%r8b, %eax
	andl	$3, %eax
nopw	%cs:(%rax,%rax)
	nop
.L8:
	movdqa	%xmm10, %xmm0
	paddd	%xmm5, %xmm0
	movdqa	%xmm10, %xmm3
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm6
	pshufd	$245, %xmm1, %xmm1
	pshufd	$245, %xmm10, %xmm3
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm1
	punpckldq	%xmm1, %xmm6
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm7
	pshufd	$245, %xmm2, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm7
	paddd	%xmm13, %xmm10
	movdqa	%xmm6, %xmm1
	movdqa	%xmm7, %xmm2
	addl	$-1, %eax
	jne	 .L8
.L7:
	pshufd	$245, %xmm6, %xmm0
	pshufd	$245, %xmm7, %xmm1
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm6, %xmm7
	pshufd	$238, %xmm7, %xmm0
	pmuludq	%xmm7, %xmm0
	pshufd	$170, %xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm0, %xmm2
	movd	%xmm2, %eax
	cmpl	%esi, %edx
	je	 .L9
	orl	$1, %esi
	movdqa	, %xmm3 .L3
.L3:
	imull	%esi, %eax
	addl	$1, %esi
	cmpl	%esi, %ecx
	jne	 .L3
	jmp	 .L2
.L0:
	retq