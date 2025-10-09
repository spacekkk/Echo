sum_abs:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r9d
	cmpl	$8, %esi
	jae	 .L1
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%r9d, %edx
	andl	$-8, %edx
	leaq	-8(%rdx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L3
	movq	%r8, %rax
	andq	$-2, %rax
	pxor	%xmm4, %xmm4
	xorl	%esi, %esi
	pxor	%xmm3, %xmm3
	nopw	(%rax,%rax)
.L4:
	movdqu	(%rdi,%rsi,4), %xmm5
	movdqu	16(%rdi,%rsi,4), %xmm2
	movdqu	32(%rdi,%rsi,4), %xmm0
	movdqu	48(%rdi,%rsi,4), %xmm1
	movdqa	%xmm5, %xmm6
	psrad	$31, %xmm6
	paddd	%xmm6, %xmm5
	pxor	%xmm6, %xmm5
	paddd	%xmm4, %xmm5
	movdqa	%xmm2, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm2
	pxor	%xmm4, %xmm2
	paddd	%xmm3, %xmm2
	movdqa	%xmm0, %xmm3
	psrad	$31, %xmm3
	paddd	%xmm3, %xmm0
	pxor	%xmm3, %xmm0
	paddd	%xmm5, %xmm0
	movdqa	%xmm1, %xmm3
	psrad	$31, %xmm3
	paddd	%xmm3, %xmm1
	pxor	%xmm3, %xmm1
	paddd	%xmm2, %xmm1
	addq	$16, %rsi
	movdqa	%xmm0, %xmm4
	movdqa	%xmm1, %xmm3
	addq	$-2, %rax
	jne	 .L4
	testb	$1, %r8b
	je	 .L5
.L7:
	movdqu	(%rdi,%rsi,4), %xmm2
	movdqu	16(%rdi,%rsi,4), %xmm3
	movdqa	%xmm2, %xmm4
	psrad	$31, %xmm4
	paddd	%xmm4, %xmm2
	pxor	%xmm4, %xmm2
	paddd	%xmm2, %xmm0
	movdqa	%xmm3, %xmm2
	psrad	$31, %xmm2
	paddd	%xmm2, %xmm3
	pxor	%xmm2, %xmm3
	paddd	%xmm3, %xmm1
.L5:
	paddd	%xmm1, %xmm0
	pshufd	$238, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$85, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpq	%r9, %rdx
	je	 .L6
	nopw	(%rax,%rax)
.L2:
	movl	(%rdi,%rdx,4), %ecx
	movl	%ecx, %esi
	negl	%esi
	cmovsl	%ecx, %esi
	addl	%esi, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r9
	jne	 .L2
.L6:
	retq
.L3:
	pxor	%xmm0, %xmm0
	xorl	%esi, %esi
	pxor	%xmm1, %xmm1
	testb	$1, %r8b
	jne	 .L7
	jmp	 .L5