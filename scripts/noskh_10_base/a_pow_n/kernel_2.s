a_pow_n:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	movl	$8, %ecx
	cmovbl	%esi, %ecx
	leal	-1(%rcx), %eax
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm2
	movd	%edi, %xmm1
	pshufd	$0, %xmm1, %xmm0
	addl	$3, %ecx
	andl	$28, %ecx
	xorl	%eax, %eax
	cmpl	$4, %ecx
	setne	%cl
	je	 .L1
	movdqa	%xmm1, %xmm4
	pmuludq	%xmm1, %xmm4
	movdqa	%xmm0, %xmm3
	pshufd	$0, %xmm4, %xmm0
	jmp	 .L2
.L0:
	movl	$1, %eax
	retq
.L1:
	movdqa	, %xmm3 .L2
.L2:
	movb	%cl, %al
	movd	%eax, %xmm4
	pshufd	$0, %xmm4, %xmm4
	pslld	$2, %xmm4
	pxor	, %xmm2 <a_pow_n+0x6d>
	por	, %xmm4 <a_pow_n+0x75>
	pcmpgtd	%xmm2, %xmm4
	pand	%xmm4, %xmm3
	pandn	%xmm0, %xmm4
	por	%xmm3, %xmm4
	pshufd	$238, %xmm4, %xmm0
	pshufd	$255, %xmm4, %xmm2
	pshufd	$245, %xmm4, %xmm3
	pmuludq	%xmm2, %xmm3
	pmuludq	%xmm4, %xmm0
	pmuludq	%xmm3, %xmm0
	movd	%xmm0, %eax
	cmpl	$9, %esi
	jl	 .L3
	leal	-8(%rsi), %ecx
	cmpl	$8, %ecx
	jb	 .L4
	movl	%ecx, %r8d
	andl	$-8, %r8d
	movd	%eax, %xmm2
	movaps	, %xmm0 <a_pow_n+0xcb>
	movss	%xmm2, %xmm0
	pshufd	$0, %xmm1, %xmm1
	leal	-8(%r8), %r9d
	movl	%r9d, %eax
	shrl	$3, %eax
	addl	$1, %eax
	movl	%eax, %edx
	andl	$7, %edx
	pshufd	$245, %xmm1, %xmm3
	cmpl	$56, %r9d
	jae	 .L5
	movdqa	, %xmm2 <a_pow_n+0xf9>
	jmp	 .L6
.L5:
	andl	$-8, %eax
	movdqa	, %xmm2 <a_pow_n+0x109>
	nopl	(%rax)
.L7:
	pshufd	$245, %xmm0, %xmm5
	pmuludq	%xmm3, %xmm5
	pmuludq	%xmm1, %xmm0
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm3, %xmm4
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm1, %xmm0
	pmuludq	%xmm3, %xmm5
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm3, %xmm4
	pmuludq	%xmm3, %xmm5
	pmuludq	%xmm1, %xmm0
	pmuludq	%xmm3, %xmm4
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm1, %xmm0
	pmuludq	%xmm3, %xmm5
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm3, %xmm4
	pmuludq	%xmm3, %xmm5
	pmuludq	%xmm1, %xmm0
	pmuludq	%xmm3, %xmm4
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm1, %xmm0
	pmuludq	%xmm3, %xmm5
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm3, %xmm4
	pmuludq	%xmm3, %xmm5
	pmuludq	%xmm1, %xmm0
	pmuludq	%xmm3, %xmm4
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm0
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	addl	$-8, %eax
	jne	 .L7
.L6:
	testl	%edx, %edx
	je	 .L8
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L9:
	pshufd	$245, %xmm0, %xmm4
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm0
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	addl	$-1, %edx
	jne	 .L9
.L8:
	pshufd	$245, %xmm0, %xmm1
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm1, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$238, %xmm2, %xmm0
	pmuludq	%xmm2, %xmm0
	pshufd	$170, %xmm3, %xmm1
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%r8d, %ecx
	je	 .L3
	andl	$7, %esi
	movl	%esi, %ecx
.L4:
	addl	$1, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L10:
	imull	%edi, %eax
	addl	$-1, %ecx
	cmpl	$1, %ecx
	ja	 .L10
.L3:
	retq