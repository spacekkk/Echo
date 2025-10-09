triangle_sum:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	$2, %edi
	jb	 .L0
	leal	-2(%rdi), %r10d
	xorl	%ecx, %ecx
	movl	%r10d, %edx
	cmpl	$8, %r10d
	jb	 .L1
	movl	%r10d, %edx
	andl	$-8, %edx
	leal	1(%rdx), %eax
	imull	%edx, %eax
	movl	%edx, %ecx
	shrl	%ecx
	leal	(%rcx,%rdx,2), %esi
	addl	$1, %esi
	imull	%ecx, %esi
	movl	$2863311531, %ecx
	imulq	%rsi, %rcx
	shrq	$32, %rcx
	andl	$-2, %ecx
	leal	(%rax,%rcx,2), %ecx
.L1:
	leal	-3(%rdi), %eax
	cmpl	%eax, %edx
	jbe	 .L2
	movl	%edx, %esi
	subl	%edi, %esi
	addl	$3, %esi
	cmpl	$8, %esi
	jb	 .L3
	movl	%esi, %r8d
	andl	$-8, %r8d
	movd	%ecx, %xmm0
	movd	%edx, %xmm1
	pshufd	$0, %xmm1, %xmm3
	paddd	, %xmm3 <triangle_sum+0x7d>
	leal	-8(%r8), %ecx
	movl	%ecx, %r9d
	shrl	$3, %r9d
	addl	$1, %r9d
	testl	%ecx, %ecx
	je	 .L4
	movl	%r9d, %edi
	andl	$-2, %edi
	pxor	%xmm2, %xmm2
	movdqa	, %xmm8 <triangle_sum+0xa7>
	pcmpeqd	%xmm9, %xmm9
	movdqa	, %xmm10 <triangle_sum+0xb5>
	movdqa	, %xmm11 <triangle_sum+0xbe>
	movdqa	, %xmm12 <triangle_sum+0xc7>
	movdqa	, %xmm13 <triangle_sum+0xd0>
	movdqa	, %xmm14 <triangle_sum+0xd9>
	movdqa	, %xmm15 <triangle_sum+0xe2>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	movdqa	%xmm3, %xmm1
	paddd	%xmm8, %xmm1
	movdqa	%xmm3, %xmm6
	psubd	%xmm9, %xmm6
	movdqa	%xmm3, %xmm7
	paddd	%xmm10, %xmm7
	pshufd	$245, %xmm6, %xmm4
	pmuludq	%xmm3, %xmm6
	pshufd	$232, %xmm6, %xmm6
	pshufd	$245, %xmm3, %xmm5
	pmuludq	%xmm4, %xmm5
	pshufd	$232, %xmm5, %xmm4
	punpckldq	%xmm4, %xmm6
	pshufd	$245, %xmm7, %xmm4
	pmuludq	%xmm1, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm4, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm7
	psrld	$1, %xmm6
	paddd	%xmm0, %xmm6
	psrld	$1, %xmm7
	paddd	%xmm2, %xmm7
	movdqa	%xmm3, %xmm1
	paddd	%xmm11, %xmm1
	movdqa	%xmm3, %xmm4
	paddd	%xmm12, %xmm4
	movdqa	%xmm3, %xmm0
	paddd	%xmm13, %xmm0
	movdqa	%xmm3, %xmm2
	paddd	%xmm14, %xmm2
	pshufd	$245, %xmm0, %xmm5
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm5, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	pshufd	$245, %xmm2, %xmm1
	pmuludq	%xmm4, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm1
	punpckldq	%xmm1, %xmm2
	psrld	$1, %xmm0
	paddd	%xmm6, %xmm0
	psrld	$1, %xmm2
	paddd	%xmm7, %xmm2
	paddd	%xmm15, %xmm3
	addl	$-2, %edi
	jne	 .L5
	testb	$1, %r9b
	je	 .L6
.L8:
	movdqa	, %xmm1 <triangle_sum+0x1ef>
	paddd	%xmm3, %xmm1
	pcmpeqd	%xmm4, %xmm4
	movdqa	%xmm3, %xmm5
	psubd	%xmm4, %xmm5
	movdqa	, %xmm4 <triangle_sum+0x207>
	paddd	%xmm3, %xmm4
	pshufd	$245, %xmm5, %xmm6
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm6, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm5
	pshufd	$245, %xmm4, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	psrld	$1, %xmm5
	paddd	%xmm5, %xmm0
	psrld	$1, %xmm4
	paddd	%xmm4, %xmm2
.L6:
	paddd	%xmm2, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %ecx
	cmpl	%r8d, %esi
	je	 .L7
	subl	%r8d, %edx
	nop
.L3:
	leal	1(%rdx), %esi
	imull	%edx, %esi
	shrl	%esi
	addl	%esi, %ecx
	addl	$-1, %edx
	cmpl	%eax, %edx
	ja	 .L3
.L7:
	movl	%eax, %edx
.L2:
	leal	1(%rdx), %esi
	imull	%edx, %esi
	shrl	%esi
	xorl	%eax, %eax
	cmpl	%r10d, %edx
	cmovnel	%esi, %eax
	addl	%ecx, %eax
.L0:
	retq
.L4:
	pxor	%xmm2, %xmm2
	testb	$1, %r9b
	jne	 .L8
	jmp	 .L6