count_odds:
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
	movdqa	, %xmm2 <count_odds+0x38>
	pxor	%xmm1, %xmm1
	nopl	(%rax)
.L3:
	movdqu	(%rdi,%rsi), %xmm3
	movdqu	16(%rdi,%rsi), %xmm4
	movdqa	%xmm3, %xmm5
	psrld	$31, %xmm5
	paddd	%xmm3, %xmm5
	psrad	$1, %xmm5
	paddd	%xmm5, %xmm5
	psubd	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrld	$31, %xmm5
	paddd	%xmm4, %xmm5
	psrad	$1, %xmm5
	paddd	%xmm5, %xmm5
	psubd	%xmm5, %xmm4
	pcmpeqd	%xmm2, %xmm3
	psubd	%xmm3, %xmm0
	pcmpeqd	%xmm2, %xmm4
	psubd	%xmm4, %xmm1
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
	movl	(%rdi,%rdx,4), %ecx
	movl	%ecx, %esi
	shrl	$31, %esi
	addl	%ecx, %esi
	andl	$-2, %esi
	subl	%esi, %ecx
	xorl	%esi, %esi
	cmpl	$1, %ecx
	sete	%sil
	addl	%esi, %eax
	addq	$1, %rdx
	cmpq	%rdx, %r8
	jne	 .L2
.L4:
	retq