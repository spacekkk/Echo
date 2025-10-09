even_after_div_three:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	cmpl	$8, %esi
	jae	 .L1
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%r8d, %edx
	andl	$-8, %edx
	leaq	(,%r8,4), %rax
	andq	$-32, %rax
	pxor	%xmm0, %xmm0
	xorl	%esi, %esi
	movdqa	, %xmm2 <even_after_div_three+0x38>
	movdqa	, %xmm3 <even_after_div_three+0x40>
	pxor	%xmm1, %xmm1
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movdqu	(%rdi,%rsi), %xmm4
	movdqu	16(%rdi,%rsi), %xmm5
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
	addq	$32, %rsi
	cmpq	%rsi, %rax
	jne	 .L3
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%r8, %rdx
	je	 .L4
	nopw	(%rax,%rax)
.L2:
	movslq	(%rdi,%rdx,4), %rsi
	imulq	$1431655766, %rsi, %rsi
	movq	%rsi, %rcx
	shrq	$63, %rcx
	shrq	$32, %rsi
	addl	%ecx, %esi
	notl	%esi
	andl	$1, %esi
	addl	%esi, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r8
	jne	 .L2
.L4:
	retq