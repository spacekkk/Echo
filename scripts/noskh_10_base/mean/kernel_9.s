mean:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-8, %eax
	je	 .L1
	movl	%eax, %eax
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	nopw	(%rax,%rax)
.L2:
	xorps	%xmm1, %xmm1
	cvtsi2ssl	(%rdi,%rdx,4), %xmm1
	xorps	%xmm2, %xmm2
	cvtsi2ssl	4(%rdi,%rdx,4), %xmm2
	addss	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtsi2ssl	8(%rdi,%rdx,4), %xmm0
	addss	%xmm1, %xmm2
	xorps	%xmm1, %xmm1
	cvtsi2ssl	12(%rdi,%rdx,4), %xmm1
	addss	%xmm2, %xmm0
	xorps	%xmm2, %xmm2
	cvtsi2ssl	16(%rdi,%rdx,4), %xmm2
	addss	%xmm0, %xmm1
	xorps	%xmm3, %xmm3
	cvtsi2ssl	20(%rdi,%rdx,4), %xmm3
	addss	%xmm1, %xmm2
	xorps	%xmm1, %xmm1
	cvtsi2ssl	24(%rdi,%rdx,4), %xmm1
	addss	%xmm2, %xmm3
	xorps	%xmm0, %xmm0
	cvtsi2ssl	28(%rdi,%rdx,4), %xmm0
	addss	%xmm3, %xmm1
	addss	%xmm1, %xmm0
	addq	$8, %rdx
	cmpq	%rax, %rdx
	jb	 .L2
	cmpl	%esi, %edx
	jl	 .L3
	jmp	 .L4
.L0:
	xorps	%xmm0, %xmm0
	retq
.L1:
	xorl	%edx, %edx
	xorps	%xmm0, %xmm0
	cmpl	%esi, %edx
	jge	 .L4
.L3:
	movl	%edx, %eax
	movl	%esi, %r8d
	movl	%esi, %ecx
	subl	%edx, %ecx
	movq	%rax, %rdx
	notq	%rdx
	addq	%r8, %rdx
	andq	$3, %rcx
	je	 .L5
	nop
.L6:
	xorps	%xmm1, %xmm1
	cvtsi2ssl	(%rdi,%rax,4), %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rax
	addq	$-1, %rcx
	jne	 .L6
.L5:
	cmpq	$3, %rdx
	jb	 .L4
	nopl	(%rax)
.L7:
	xorps	%xmm1, %xmm1
	cvtsi2ssl	(%rdi,%rax,4), %xmm1
	xorps	%xmm2, %xmm2
	cvtsi2ssl	4(%rdi,%rax,4), %xmm2
	addss	%xmm0, %xmm1
	xorps	%xmm3, %xmm3
	cvtsi2ssl	8(%rdi,%rax,4), %xmm3
	addss	%xmm1, %xmm2
	xorps	%xmm0, %xmm0
	cvtsi2ssl	12(%rdi,%rax,4), %xmm0
	addss	%xmm2, %xmm3
	addss	%xmm3, %xmm0
	addq	$4, %rax
	cmpq	%rax, %r8
	jne	 .L7
.L4:
	xorps	%xmm1, %xmm1
	cvtsi2ss	%esi, %xmm1
	divss	%xmm1, %xmm0
	retq