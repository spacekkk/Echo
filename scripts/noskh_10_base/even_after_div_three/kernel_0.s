even_after_div_three:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	cmpq	$8, %rsi
	jae	 .L1
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movq	%rsi, %r8
	andq	$-8, %r8
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	movdqa	, %xmm2 <even_after_div_three+0x2d>
	movdqa	, %xmm3 <even_after_div_three+0x35>
	pxor	%xmm1, %xmm1
	nopl	(%rax)
.L3:
	movdqu	(%rdi,%rax,4), %xmm4
	movdqu	16(%rdi,%rax,4), %xmm5
	pshufd	$245, %xmm4, %xmm6
	pxor	%xmm7, %xmm7
	pcmpgtd	%xmm4, %xmm7
	pmuludq	%xmm2, %xmm4
	pshufd	$237, %xmm4, %xmm4
	pmuludq	%xmm2, %xmm6
	pshufd	$237, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm4
	pand	%xmm2, %xmm7
	psubd	%xmm7, %xmm4
	movdqa	%xmm4, %xmm6
	psrld	$31, %xmm6
	paddd	%xmm4, %xmm6
	pshufd	$245, %xmm5, %xmm4
	pxor	%xmm7, %xmm7
	pcmpgtd	%xmm5, %xmm7
	pmuludq	%xmm2, %xmm5
	pshufd	$237, %xmm5, %xmm5
	pmuludq	%xmm2, %xmm4
	pshufd	$237, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm5
	pand	%xmm2, %xmm7
	psubd	%xmm7, %xmm5
	movdqa	%xmm5, %xmm4
	psrld	$31, %xmm4
	paddd	%xmm5, %xmm4
	pandn	%xmm3, %xmm6
	paddd	%xmm6, %xmm0
	pandn	%xmm3, %xmm4
	paddd	%xmm4, %xmm1
	addq	$8, %rax
	cmpq	%rax, %r8
	jne	 .L3
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%rsi, %r8
	je	 .L4
	nopw	(%rax,%rax)
.L2:
	movslq	(%rdi,%r8,4), %rdx
	imulq	$1431655766, %rdx, %rdx
	movq	%rdx, %rcx
	shrq	$63, %rcx
	shrq	$32, %rdx
	addl	%ecx, %edx
	notl	%edx
	andl	$1, %edx
	addl	%edx, %eax
	addq	$1, %r8
	cmpq	%r8, %rsi
	jne	 .L2
.L4:
	retq