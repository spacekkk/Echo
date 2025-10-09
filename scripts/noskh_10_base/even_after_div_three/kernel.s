even_after_div_three:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	%esi, %edx
	jge	 .L0
	movslq	%edx, %rcx
	movslq	%esi, %r9
	movq	%r9, %r8
	subq	%rcx, %r8
	xorl	%eax, %eax
	cmpq	$8, %r8
	jae	 .L1
	movq	%rcx, %rdx
	jmp	 .L2
.L1:
	movq	%r8, %rsi
	andq	$-8, %rsi
	leaq	(%rsi,%rcx), %rdx
	leaq	(%rdi,%rcx,4), %rax
	addq	$16, %rax
	pxor	%xmm0, %xmm0
	xorl	%ecx, %ecx
	movdqa	, %xmm2 <even_after_div_three+0x47>
	movdqa	, %xmm3 <even_after_div_three+0x4f>
	pxor	%xmm1, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L3:
	movdqu	-16(%rax,%rcx,4), %xmm4
	movdqu	(%rax,%rcx,4), %xmm5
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
	addq	$8, %rcx
	cmpq	%rcx, %rsi
	jne	 .L3
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%rsi, %r8
	je	 .L0
	nopw	(%rax,%rax)
.L2:
	movslq	(%rdi,%rdx,4), %rcx
	imulq	$1431655766, %rcx, %rcx
	movq	%rcx, %rsi
	shrq	$63, %rsi
	shrq	$32, %rcx
	addl	%esi, %ecx
	notl	%ecx
	andl	$1, %ecx
	addl	%ecx, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r9
	jne	 .L2
.L0:
	retq