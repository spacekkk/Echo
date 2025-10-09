even_after_div_three:
	.cfi_startproc
	xorl	%eax, %eax
	movl	%esi, %ecx
	subl	%edx, %ecx
	jle	 .L0
	movslq	%edx, %rdx
	movslq	%esi, %r10
	movq	%r10, %r8
	subq	%rdx, %r8
	xorl	%eax, %eax
	cmpl	$7, %ecx
	jle	 .L1
	cmpq	$8, %r8
	jae	 .L2
	movq	%rdx, %rsi
	jmp	 .L3
.L1:
	cmpq	$8, %r8
	jae	 .L4
	movq	%rdx, %rsi
	jmp	 .L5
.L2:
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	(%r9,%rdx), %rsi
	leaq	(%rdi,%rdx,4), %rax
	addq	$16, %rax
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	movdqa	, %xmm2 <even_after_div_three+0x60>
	movdqa	, %xmm8 <even_after_div_three+0x69>
	pxor	%xmm1, %xmm1
	nopl	(%rax)
.L6:
	movdqu	-16(%rax,%rdx,4), %xmm4
	movdqu	(%rax,%rdx,4), %xmm5
	movdqa	%xmm4, %xmm6
	pmuludq	%xmm2, %xmm6
	pshufd	$237, %xmm6, %xmm6
	pshufd	$245, %xmm4, %xmm7
	pmuludq	%xmm2, %xmm7
	pshufd	$237, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm6
	movdqa	%xmm5, %xmm7
	pmuludq	%xmm2, %xmm7
	pshufd	$237, %xmm7, %xmm7
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm7
	psubd	%xmm6, %xmm4
	psubd	%xmm7, %xmm5
	pandn	%xmm8, %xmm4
	paddd	%xmm4, %xmm0
	pandn	%xmm8, %xmm5
	paddd	%xmm5, %xmm1
	addq	$8, %rdx
	cmpq	%rdx, %r9
	jne	 .L6
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%r9, %r8
	je	 .L0
	nop
.L3:
	movslq	(%rdi,%rsi,4), %rcx
	imulq	$1431655766, %rcx, %rdx
	shrq	$32, %rdx
	subl	%edx, %ecx
	notl	%ecx
	andl	$1, %ecx
	addl	%ecx, %eax
	addq	$1, %rsi
	cmpq	%rsi, %r10
	jne	 .L3
	jmp	 .L0
.L4:
	movq	%r8, %r9
	andq	$-8, %r9
	leaq	(%r9,%rdx), %rsi
	leaq	(%rdi,%rdx,4), %rax
	addq	$16, %rax
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	movdqa	, %xmm2 <even_after_div_three+0x147>
	movdqa	, %xmm8 <even_after_div_three+0x150>
	pxor	%xmm1, %xmm1
nopw	%cs:(%rax,%rax)
	nop
.L7:
	movdqu	-16(%rax,%rdx,4), %xmm4
	movdqu	(%rax,%rdx,4), %xmm5
	movdqa	%xmm4, %xmm6
	pmuludq	%xmm2, %xmm6
	pshufd	$237, %xmm6, %xmm6
	pshufd	$245, %xmm4, %xmm7
	pmuludq	%xmm2, %xmm7
	pshufd	$237, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm6
	movdqa	%xmm5, %xmm7
	pmuludq	%xmm2, %xmm7
	pshufd	$237, %xmm7, %xmm7
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$237, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm7
	psubd	%xmm6, %xmm4
	psubd	%xmm7, %xmm5
	pandn	%xmm8, %xmm4
	paddd	%xmm4, %xmm0
	pandn	%xmm8, %xmm5
	paddd	%xmm5, %xmm1
	addq	$8, %rdx
	cmpq	%rdx, %r9
	jne	 .L7
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%r9, %r8
	je	 .L0
	nopl	(%rax,%rax)
.L5:
	movslq	(%rdi,%rsi,4), %rcx
	imulq	$1431655766, %rcx, %rdx
	shrq	$32, %rdx
	subl	%edx, %ecx
	notl	%ecx
	andl	$1, %ecx
	addl	%ecx, %eax
	addq	$1, %rsi
	cmpq	%rsi, %r10
	jne	 .L5
.L0:
	retq