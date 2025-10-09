a_pow_n:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$7, %esi
	jbe	 .L1
	movl	%esi, %ecx
	shrl	$3, %ecx
	cmpl	$56, %esi
	jae	 .L2
	movl	$1, %eax
	xorl	%r9d, %r9d
	jmp	 .L3
.L0:
	movl	$1, %eax
	retq
.L1:
	leal	-1(%rsi), %eax
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm1
	movd	%edi, %xmm2
	pshufd	$0, %xmm2, %xmm0
	addl	$3, %esi
	andl	$-4, %esi
	xorl	%eax, %eax
	cmpl	$4, %esi
	setne	%cl
	je	 .L4
	pmuludq	%xmm2, %xmm2
	movdqa	%xmm0, %xmm3
	pshufd	$0, %xmm2, %xmm0
	jmp	 .L5
.L2:
	leal	1(%rcx), %r8d
	movl	%r8d, %r9d
	andl	$-8, %r9d
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leal	-8(%r9), %r10d
	movl	%r10d, %eax
	shrl	$3, %eax
	addl	$1, %eax
	movl	%eax, %edx
	andl	$7, %edx
	pshufd	$245, %xmm0, %xmm2
	cmpl	$56, %r10d
	jae	 .L6
	movdqa	, %xmm1 <a_pow_n+0x93>
	movdqa	%xmm1, %xmm3
	jmp	 .L7
.L4:
	movdqa	, %xmm3 .L5
.L5:
	movb	%cl, %al
	movd	%eax, %xmm2
	pshufd	$0, %xmm2, %xmm2
	pslld	$2, %xmm2
	pxor	, %xmm1 <a_pow_n+0xbc>
	por	, %xmm2 <a_pow_n+0xc4>
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm0, %xmm2
	por	%xmm3, %xmm2
	jmp	 .L8
.L6:
	andl	$-8, %eax
	movdqa	, %xmm1 <a_pow_n+0xe4>
	movdqa	%xmm1, %xmm3
	nopl	(%rax,%rax)
.L9:
	pshufd	$245, %xmm1, %xmm5
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm1
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	addl	$-8, %eax
	jne	 .L9
.L7:
	testl	%edx, %edx
	je	 .L10
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L11:
	pshufd	$245, %xmm1, %xmm4
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm1
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	addl	$-1, %edx
	jne	 .L11
.L10:
	pshufd	$245, %xmm1, %xmm0
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$238, %xmm3, %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$170, %xmm2, %xmm1
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%r9d, %r8d
	je	 .L12
.L3:
	subl	%r9d, %ecx
	addl	$1, %ecx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L13:
	imull	%edi, %eax
	addl	$-1, %ecx
	jne	 .L13
.L12:
	andl	$7, %esi
	je	 .L14
	leal	-1(%rsi), %ecx
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movd	%eax, %xmm2
	movaps	, %xmm1 <a_pow_n+0x258>
	movss	%xmm2, %xmm1
	movd	%edi, %xmm2
	pshufd	$0, %xmm2, %xmm2
	addl	$3, %esi
	andl	$12, %esi
	xorl	%eax, %eax
	movaps	%xmm1, %xmm4
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm3
	movdqa	, %xmm5 <a_pow_n+0x281>
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm6
	punpckldq	%xmm6, %xmm3
	cmpl	$4, %esi
	setne	%cl
	je	 .L15
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pmuludq	%xmm2, %xmm4
	movdqa	%xmm3, %xmm1
	pshufd	$232, %xmm4, %xmm3
	punpckldq	%xmm5, %xmm3
.L15:
	movb	%cl, %al
	movd	%eax, %xmm2
	pshufd	$0, %xmm2, %xmm2
	pslld	$2, %xmm2
	pxor	, %xmm0 <a_pow_n+0x2c8>
	por	, %xmm2 <a_pow_n+0x2d0>
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm3, %xmm2
	por	%xmm1, %xmm2
.L8:
	pshufd	$238, %xmm2, %xmm0
	pshufd	$255, %xmm2, %xmm1
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm1, %xmm3
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm3, %xmm0
	movd	%xmm0, %eax
.L14:
	retq