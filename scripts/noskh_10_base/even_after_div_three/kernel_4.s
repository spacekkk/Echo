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
	pxor	%xmm8, %xmm8
	xorl	%eax, %eax
	movdqa	, %xmm10 <even_after_div_three+0x2f>
	movdqa	, %xmm9 <even_after_div_three+0x38>
	pxor	%xmm11, %xmm11
	pxor	%xmm1, %xmm1
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L3:
	movdqu	(%rdi,%rax,4), %xmm6
	movdqu	16(%rdi,%rax,4), %xmm5
	movdqa	%xmm6, %xmm0
	pmuludq	%xmm10, %xmm0
	pshufd	$237, %xmm0, %xmm0
	pshufd	$245, %xmm6, %xmm7
	pmuludq	%xmm10, %xmm7
	pshufd	$237, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm0
	pxor	%xmm7, %xmm7
	pcmpgtd	%xmm6, %xmm7
	pand	%xmm10, %xmm7
	psubd	%xmm7, %xmm0
	movdqa	%xmm0, %xmm2
	psrld	$31, %xmm2
	paddd	%xmm0, %xmm2
	movdqa	%xmm5, %xmm0
	pmuludq	%xmm10, %xmm0
	pshufd	$237, %xmm0, %xmm0
	pshufd	$245, %xmm5, %xmm4
	pmuludq	%xmm10, %xmm4
	pshufd	$237, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm0
	pxor	%xmm4, %xmm4
	pcmpgtd	%xmm5, %xmm4
	pand	%xmm10, %xmm4
	psubd	%xmm4, %xmm0
	movdqa	%xmm0, %xmm3
	psrld	$31, %xmm3
	paddd	%xmm0, %xmm3
	movdqa	%xmm2, %xmm0
	psrld	$31, %xmm0
	paddd	%xmm2, %xmm0
	psrad	$1, %xmm0
	paddd	%xmm0, %xmm0
	movdqa	%xmm2, %xmm7
	paddd	%xmm2, %xmm7
	paddd	%xmm2, %xmm7
	psubd	%xmm0, %xmm2
	movdqa	%xmm3, %xmm0
	psrld	$31, %xmm0
	paddd	%xmm3, %xmm0
	psrad	$1, %xmm0
	paddd	%xmm0, %xmm0
	movdqa	%xmm3, %xmm4
	paddd	%xmm3, %xmm4
	paddd	%xmm3, %xmm4
	psubd	%xmm0, %xmm3
	pcmpeqd	%xmm9, %xmm2
	pcmpeqd	%xmm9, %xmm3
	psubd	%xmm7, %xmm6
	psubd	%xmm4, %xmm5
	pcmpeqd	%xmm8, %xmm6
	pandn	%xmm2, %xmm6
	psubd	%xmm6, %xmm11
	pcmpeqd	%xmm8, %xmm5
	pandn	%xmm3, %xmm5
	psubd	%xmm5, %xmm1
	addq	$8, %rax
	cmpq	%rax, %r8
	jne	 .L3
	paddd	%xmm11, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%rsi, %r8
	je	 .L4
.L2:
	movl	%eax, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L5:
	movslq	(%rdi,%r8,4), %r9
	imulq	$1431655766, %r9, %rcx
	movq	%rcx, %rax
	shrq	$63, %rax
	shrq	$32, %rcx
	addl	%eax, %ecx
	movl	%ecx, %eax
	shrl	$31, %eax
	addl	%ecx, %eax
	andl	$-2, %eax
	subl	%eax, %ecx
	imull	$2863311531, %r9d, %eax
	addl	$715827882, %eax
	cmpl	$1431655765, %eax
	movl	%edx, %eax
	sbbl	$-1, %eax
	cmpl	$1, %ecx
	cmovnel	%edx, %eax
	addq	$1, %r8
	movl	%eax, %edx
	cmpq	%r8, %rsi
	jne	 .L5
.L4:
	retq