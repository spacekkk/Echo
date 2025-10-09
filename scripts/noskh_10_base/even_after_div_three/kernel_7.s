even_after_div_three:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	cmpl	$8, %esi
	jae	 .L1
	xorl	%r9d, %r9d
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%r8d, %r9d
	andl	$-8, %r9d
	leaq	(,%r8,4), %rax
	andq	$-32, %rax
	pxor	%xmm8, %xmm8
	xorl	%esi, %esi
	movdqa	, %xmm11 <even_after_div_three+0x3c>
	pcmpeqd	%xmm9, %xmm9
	movdqa	, %xmm10 <even_after_div_three+0x4a>
	pxor	%xmm4, %xmm4
	pxor	%xmm12, %xmm12
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movdqu	(%rdi,%rsi), %xmm2
	movdqu	16(%rdi,%rsi), %xmm1
	movdqa	%xmm2, %xmm0
	pmuludq	%xmm11, %xmm0
	pshufd	$237, %xmm0, %xmm0
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm11, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm0
	pxor	%xmm3, %xmm3
	pcmpgtd	%xmm2, %xmm3
	pand	%xmm11, %xmm3
	psubd	%xmm3, %xmm0
	movdqa	%xmm0, %xmm3
	psrld	$31, %xmm3
	paddd	%xmm0, %xmm3
	movdqa	%xmm1, %xmm0
	pmuludq	%xmm11, %xmm0
	pshufd	$237, %xmm0, %xmm0
	pshufd	$245, %xmm1, %xmm5
	pmuludq	%xmm11, %xmm5
	pshufd	$237, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm0
	pxor	%xmm5, %xmm5
	pcmpgtd	%xmm1, %xmm5
	pand	%xmm11, %xmm5
	psubd	%xmm5, %xmm0
	movdqa	%xmm0, %xmm5
	psrld	$31, %xmm5
	paddd	%xmm0, %xmm5
	movdqa	%xmm3, %xmm0
	paddd	%xmm3, %xmm0
	paddd	%xmm3, %xmm0
	movdqa	%xmm2, %xmm7
	psubd	%xmm0, %xmm7
	movdqa	%xmm5, %xmm0
	paddd	%xmm5, %xmm0
	paddd	%xmm5, %xmm0
	movdqa	%xmm1, %xmm6
	psubd	%xmm0, %xmm6
	pcmpeqd	%xmm8, %xmm7
	pcmpeqd	%xmm8, %xmm6
	pand	%xmm2, %xmm7
	pand	%xmm1, %xmm6
	pxor	%xmm9, %xmm7
	pxor	%xmm9, %xmm6
	paddd	%xmm3, %xmm7
	paddd	%xmm5, %xmm6
	pandn	%xmm10, %xmm7
	paddd	%xmm7, %xmm4
	pandn	%xmm10, %xmm6
	paddd	%xmm6, %xmm12
	addq	$32, %rsi
	cmpq	%rsi, %rax
	jne	 .L3
	paddd	%xmm4, %xmm12
	pshufd	$238, %xmm12, %xmm0
	paddd	%xmm12, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%r8, %r9
	je	 .L4
	nopw	(%rax,%rax)
.L2:
	movslq	(%rdi,%r9,4), %rsi
	imulq	$1431655766, %rsi, %rcx
	movq	%rcx, %rdx
	shrq	$63, %rdx
	shrq	$32, %rcx
	addl	%edx, %ecx
	imull	$2863311531, %esi, %edx
	addl	$715827882, %edx
	cmpl	$1431655765, %edx
	setae	%dl
	notb	%sil
	orb	%dl, %sil
	movzbl	%sil, %edx
	addl	%ecx, %edx
	notl	%edx
	andl	$1, %edx
	addl	%edx, %eax
	addq	$1, %r9
	cmpq	%r9, %r8
	jne	 .L2
.L4:
	retq