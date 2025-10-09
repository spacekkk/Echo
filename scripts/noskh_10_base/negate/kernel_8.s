negate:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	movl	%esi, %ecx
	shrl	$3, %ecx
	cmpl	$1, %ecx
	jne	 .L2
	xorl	%edx, %edx
	movl	%esi, %ecx
	andl	$7, %ecx
	testb	$8, %sil
	jne	 .L3
	jmp	 .L4
.L1:
	negl	(%rdi)
	cmpl	$1, %esi
	je	 .L0
	negl	4(%rdi)
	cmpl	$2, %esi
	je	 .L0
	negl	8(%rdi)
	cmpl	$3, %esi
	je	 .L0
	negl	12(%rdi)
	cmpl	$4, %esi
	je	 .L0
	negl	16(%rdi)
	cmpl	$5, %esi
	je	 .L0
	negl	20(%rdi)
	cmpl	$6, %esi
	je	 .L0
	negl	24(%rdi)
	jmp	 .L0
.L2:
	andl	$-2, %ecx
	xorl	%eax, %eax
	movabsq	$34359738368, %r8
	nopl	(%rax,%rax)
.L5:
	shlq	$32, %rax
	movq	%rax, %rdx
	sarq	$30, %rdx
	movdqu	(%rdi,%rdx), %xmm0
	movdqu	16(%rdi,%rdx), %xmm1
	pxor	%xmm2, %xmm2
	psubd	%xmm0, %xmm2
	movdqu	%xmm2, (%rdi,%rdx)
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, 16(%rdi,%rdx)
	addq	%r8, %rax
	movq	%rax, %rdx
	sarq	$32, %rdx
	sarq	$30, %rax
	movdqu	(%rdi,%rax), %xmm0
	movdqu	16(%rdi,%rax), %xmm1
	pxor	%xmm2, %xmm2
	psubd	%xmm0, %xmm2
	movdqu	%xmm2, (%rdi,%rax)
	pxor	%xmm0, %xmm0
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, 16(%rdi,%rax)
	movq	%rdx, %rax
	addq	$8, %rax
	addl	$-2, %ecx
	jne	 .L5
	movslq	%eax, %rdx
	movl	%esi, %ecx
	andl	$7, %ecx
	testb	$8, %sil
	je	 .L4
.L3:
	pxor	%xmm0, %xmm0
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	pxor	%xmm3, %xmm3
	psubd	%xmm1, %xmm3
	movdqu	%xmm3, (%rdi,%rdx,4)
	psubd	%xmm2, %xmm0
	movdqu	%xmm0, 16(%rdi,%rdx,4)
	addq	$8, %rdx
	movq	%rdx, %rax
.L4:
	testl	%ecx, %ecx
	je	 .L0
	cltq
	negl	(%rdi,%rax,4)
	cmpl	$1, %ecx
	je	 .L0
	negl	4(%rdi,%rax,4)
	cmpl	$2, %ecx
	je	 .L0
	negl	8(%rdi,%rax,4)
	cmpl	$3, %ecx
	je	 .L0
	negl	12(%rdi,%rax,4)
	cmpl	$4, %ecx
	je	 .L0
	negl	16(%rdi,%rax,4)
	cmpl	$5, %ecx
	je	 .L0
	negl	20(%rdi,%rax,4)
	cmpl	$6, %ecx
	jne	 .L6
.L0:
	retq
.L6:
	negl	24(%rdi,%rax,4)
	retq