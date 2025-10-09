even_after_div_three:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	cmpq	$8, %rsi
	jae	 .L1
	xorl	%r9d, %r9d
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movq	%rsi, %r9
	andq	$-8, %r9
	pxor	%xmm8, %xmm8
	xorl	%eax, %eax
	movdqa	, %xmm2 <even_after_div_three+0x2e>
	movdqa	, %xmm9 <even_after_div_three+0x37>
	pxor	%xmm3, %xmm3
	pxor	%xmm1, %xmm1
	nop
.L3:
	movdqu	(%rdi,%rax,4), %xmm7
	movdqu	16(%rdi,%rax,4), %xmm6
	movdqa	%xmm7, %xmm5
	pmuludq	%xmm2, %xmm5
	pshufd	$237, %xmm5, %xmm5
	pshufd	$245, %xmm7, %xmm0
	pmuludq	%xmm2, %xmm0
	pshufd	$237, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm5
	psrld	$1, %xmm5
	movdqa	%xmm5, %xmm0
	paddd	%xmm5, %xmm0
	paddd	%xmm5, %xmm0
	psubd	%xmm0, %xmm7
	movdqa	%xmm6, %xmm0
	pmuludq	%xmm2, %xmm0
	pshufd	$237, %xmm0, %xmm0
	pshufd	$245, %xmm6, %xmm4
	pmuludq	%xmm2, %xmm4
	pshufd	$237, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm0
	psrld	$1, %xmm0
	movdqa	%xmm0, %xmm4
	paddd	%xmm0, %xmm4
	paddd	%xmm0, %xmm4
	psubd	%xmm4, %xmm6
	pcmpeqd	%xmm8, %xmm7
	pcmpeqd	%xmm8, %xmm6
	pandn	%xmm7, %xmm5
	pandn	%xmm6, %xmm0
	pand	%xmm9, %xmm5
	paddd	%xmm5, %xmm3
	pand	%xmm9, %xmm0
	paddd	%xmm0, %xmm1
	addq	$8, %rax
	cmpq	%rax, %r9
	jne	 .L3
	paddd	%xmm3, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%rsi, %r9
	je	 .L4
.L2:
	movl	$2863311531, %r8d
	movl	%eax, %edx
	nopl	(%rax,%rax)
.L5:
	movl	(%rdi,%r9,4), %eax
	imull	$2863311531, %eax, %ecx
	imulq	%r8, %rax
	shrq	$33, %rax
	notl	%eax
	andl	$1, %eax
	addl	%edx, %eax
	cmpl	$1431655766, %ecx
	cmovael	%edx, %eax
	addq	$1, %r9
	movl	%eax, %edx
	cmpq	%r9, %rsi
	jne	 .L5
.L4:
	retq