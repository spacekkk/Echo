a_pow_n:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r10d
	andl	$7, %r10d
	andl	$-8, %esi
	je	 .L1
	leal	-8(%rsi), %r9d
	cmpl	$56, %r9d
	jae	 .L2
	movl	%edi, %eax
	jmp	 .L3
.L0:
	movl	$1, %eax
	retq
.L1:
	movl	$1, %eax
	jmp	 .L4
.L2:
	shrl	$3, %r9d
	addl	$1, %r9d
	movl	%r9d, %r8d
	andl	$-8, %r8d
	movd	%edi, %xmm1
	movaps	, %xmm0 <a_pow_n+0x4b>
	movss	%xmm1, %xmm0
	movd	%edi, %xmm1
	pshufd	$0, %xmm1, %xmm1
	leal	-8(%r8), %ecx
	movl	%ecx, %eax
	shrl	$3, %eax
	addl	$1, %eax
	movl	%eax, %edx
	andl	$7, %edx
	pshufd	$245, %xmm1, %xmm3
	cmpl	$56, %ecx
	jae	 .L5
	movdqa	, %xmm2 <a_pow_n+0x7b>
	jmp	 .L6
.L5:
	andl	$-8, %eax
	movdqa	, %xmm2 <a_pow_n+0x8b>
	nopl	(%rax,%rax)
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
	cmpl	%r8d, %r9d
	je	 .L4
	shll	$3, %r8d
	subl	%r8d, %esi
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	imull	%edi, %eax
	addl	$-8, %esi
	jne	 .L3
.L4:
	testl	%r10d, %r10d
	je	 .L10
	leal	-1(%r10), %ecx
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movd	%eax, %xmm2
	movaps	, %xmm1 <a_pow_n+0x1f9>
	movss	%xmm2, %xmm1
	movd	%edi, %xmm2
	pshufd	$0, %xmm2, %xmm3
	addl	$3, %r10d
	andl	$-4, %r10d
	xorl	%eax, %eax
	movaps	%xmm1, %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm2
	movdqa	, %xmm5 <a_pow_n+0x224>
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm6
	punpckldq	%xmm6, %xmm2
	cmpl	$4, %r10d
	setne	%cl
	je	 .L11
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pmuludq	%xmm3, %xmm4
	movdqa	%xmm2, %xmm1
	pshufd	$232, %xmm4, %xmm2
	punpckldq	%xmm5, %xmm2
.L11:
	movb	%cl, %al
	movd	%eax, %xmm3
	pshufd	$0, %xmm3, %xmm3
	pslld	$2, %xmm3
	pxor	, %xmm0 <a_pow_n+0x26c>
	por	, %xmm3 <a_pow_n+0x274>
	pcmpgtd	%xmm0, %xmm3
	pand	%xmm3, %xmm1
	pandn	%xmm2, %xmm3
	por	%xmm1, %xmm3
	pshufd	$238, %xmm3, %xmm0
	pshufd	$255, %xmm3, %xmm1
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm3, %xmm0
	pmuludq	%xmm2, %xmm0
	movd	%xmm0, %eax
.L10:
	retq