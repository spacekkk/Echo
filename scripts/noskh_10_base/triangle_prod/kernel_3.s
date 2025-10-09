triangle_prod:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jae	 .L0
.L2:
	retq
.L0:
	addl	$1, %edi
	movl	$1, %eax
	movl	$2, %ecx
	xorl	%esi, %esi
	movl	$4294967289, %r11d
	movdqa	, %xmm13 <triangle_prod+0x29>
	movdqa	, %xmm4 <triangle_prod+0x31>
	movdqa	, %xmm9 <triangle_prod+0x3a>
	movdqa	, %xmm14 <triangle_prod+0x43>
	movdqa	, %xmm15 <triangle_prod+0x4c>
	movdqa	, %xmm0 <triangle_prod+0x54>
	movdqa	, %xmm11 <triangle_prod+0x5d>
	jmp	 .L1
	nop
.L10:
	movdqa	, %xmm0 .L11
.L11:
	leal	1(%rcx), %edx
	addl	$1, %r11d
	movl	%r8d, %esi
	cmpl	%edi, %ecx
	movl	%edx, %ecx
	je	 .L2
.L1:
	leal	1(%rsi), %r8d
	cmpl	$8, %r8d
	jae	 .L3
	movl	$1, %esi
	jmp	 .L4
	nopl	(%rax)
.L3:
	movl	%r11d, %r9d
	shrl	$3, %r9d
	addl	$-7, %esi
	movl	%esi, %r10d
	shrl	$3, %r10d
	addl	$1, %r10d
	movd	%eax, %xmm2
	movaps	, %xmm1 <triangle_prod+0xb0>
	movss	%xmm2, %xmm1
	cmpl	$24, %esi
	jae	 .L5
	movdqa	, %xmm10 <triangle_prod+0xc2>
	movdqa	, %xmm2 <triangle_prod+0xca>
	jmp	 .L6
	nop
.L5:
	leal	1(%r9), %eax
	andl	$-4, %eax
	movdqa	, %xmm10 <triangle_prod+0xe0>
	movdqa	, %xmm2 <triangle_prod+0xe8>
	movdqa	%xmm0, %xmm12
	nopl	(%rax)
.L7:
	movdqa	%xmm10, %xmm6
	paddd	%xmm13, %xmm6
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
	paddd	, %xmm2 <triangle_prod+0x135>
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
	jne	 .L7
.L6:
	movl	%r8d, %esi
	andl	$-8, %esi
	movdqa	%xmm1, %xmm6
	movdqa	%xmm2, %xmm7
	testb	$3, %r10b
	movdqa	, %xmm5 <triangle_prod+0x208>
	je	 .L8
	addb	$1, %r9b
	movzbl	%r9b, %eax
	andl	$3, %eax
nopw	%cs:(%rax,%rax)
	nop
.L9:
	movdqa	%xmm10, %xmm0
	paddd	%xmm13, %xmm0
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
	paddd	%xmm5, %xmm10
	movdqa	%xmm6, %xmm1
	movdqa	%xmm7, %xmm2
	addl	$-1, %eax
	jne	 .L9
.L8:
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
	cmpl	%esi, %r8d
	je	 .L10
	orl	$1, %esi
	movdqa	, %xmm0 <triangle_prod+0x2c2>
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	imull	%esi, %eax
	addl	$1, %esi
	cmpl	%esi, %ecx
	jne	 .L4
	jmp	 .L11