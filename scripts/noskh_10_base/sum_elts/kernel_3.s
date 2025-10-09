sum_elts:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	$8, %esi
	jl	 .L0
	addl	$-8, %esi
	movl	%esi, %r8d
	shrl	$3, %r8d
	addl	$1, %r8d
	cmpl	$8, %esi
	jae	 .L1
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movl	%r8d, %esi
	andl	$-2, %esi
	xorl	%edx, %edx
	xorl	%eax, %eax
	nop
.L3:
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	paddd	%xmm0, %xmm1
	movdqu	32(%rdi,%rdx,4), %xmm0
	movdqu	48(%rdi,%rdx,4), %xmm2
	paddd	%xmm0, %xmm2
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	addl	%eax, %ecx
	pshufd	$238, %xmm2, %xmm0
	paddd	%xmm2, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	addl	%ecx, %eax
	addq	$16, %rdx
	addq	$-2, %rsi
	jne	 .L3
.L2:
	testb	$1, %r8b
	je	 .L0
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %ecx
	addl	%ecx, %eax
.L0:
	retq