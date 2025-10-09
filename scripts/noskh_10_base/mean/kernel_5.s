mean:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$7, %eax
	cmpl	$8, %esi
	jae	 .L1
	xorps	%xmm0, %xmm0
	xorl	%ecx, %ecx
	testl	%eax, %eax
	jne	 .L2
.L7:
	xorps	%xmm1, %xmm1
	cvtsi2ss	%esi, %xmm1
	divss	%xmm1, %xmm0
	retq
.L0:
	xorps	%xmm0, %xmm0
	retq
.L1:
	movl	%esi, %edx
	shrl	$3, %edx
	cmpl	$1, %edx
	jne	 .L3
	xorps	%xmm0, %xmm0
	xorl	%ecx, %ecx
	jmp	 .L4
.L3:
	andl	$-2, %edx
	xorps	%xmm0, %xmm0
	xorl	%ecx, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L5:
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	paddd	%xmm1, %xmm2
	movdqu	32(%rdi,%rcx,4), %xmm1
	movdqu	48(%rdi,%rcx,4), %xmm3
	paddd	%xmm1, %xmm3
	pshufd	$238, %xmm2, %xmm1
	paddd	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	cvtdq2ps	%xmm2, %xmm1
	addss	%xmm0, %xmm1
	pshufd	$238, %xmm3, %xmm0
	paddd	%xmm3, %xmm0
	pshufd	$85, %xmm0, %xmm2
	paddd	%xmm0, %xmm2
	cvtdq2ps	%xmm2, %xmm0
	addss	%xmm1, %xmm0
	addq	$16, %rcx
	addl	$-2, %edx
	jne	 .L5
.L4:
	testb	$8, %sil
	je	 .L6
	movdqu	(%rdi,%rcx,4), %xmm1
	movdqu	16(%rdi,%rcx,4), %xmm2
	paddd	%xmm1, %xmm2
	pshufd	$238, %xmm2, %xmm1
	paddd	%xmm2, %xmm1
	pshufd	$85, %xmm1, %xmm2
	paddd	%xmm1, %xmm2
	cvtdq2ps	%xmm2, %xmm1
	addss	%xmm1, %xmm0
.L6:
	movl	%esi, %ecx
	andl	$-8, %ecx
	testl	%eax, %eax
	je	 .L7
.L2:
	xorps	%xmm1, %xmm1
	cvtsi2ssl	(%rdi,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	cmpl	$1, %eax
	je	 .L7
	xorps	%xmm1, %xmm1
	cvtsi2ssl	4(%rdi,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	cmpl	$2, %eax
	je	 .L7
	xorps	%xmm1, %xmm1
	cvtsi2ssl	8(%rdi,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	cmpl	$3, %eax
	je	 .L7
	xorps	%xmm1, %xmm1
	cvtsi2ssl	12(%rdi,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	cmpl	$4, %eax
	je	 .L7
	xorps	%xmm1, %xmm1
	cvtsi2ssl	16(%rdi,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	cmpl	$5, %eax
	je	 .L7
	xorps	%xmm1, %xmm1
	cvtsi2ssl	20(%rdi,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	cmpl	$6, %eax
	je	 .L7
	xorps	%xmm1, %xmm1
	cvtsi2ssl	24(%rdi,%rcx,4), %xmm1
	addss	%xmm1, %xmm0
	xorps	%xmm1, %xmm1
	cvtsi2ss	%esi, %xmm1
	divss	%xmm1, %xmm0
	retq