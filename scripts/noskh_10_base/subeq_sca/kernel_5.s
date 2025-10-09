subeq_sca:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	cmpl	$8, %edx
	jb	 .L1
	movl	%edx, %ecx
	andl	$-8, %ecx
	leaq	-16(%rdi,%rcx,4), %rax
	je	 .L2
	leaq	(%rdi,%rcx,4), %rcx
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
nopw	%cs:(%rax,%rax)
.L3:
	movdqu	(%rdi), %xmm1
	movdqu	16(%rdi), %xmm2
	psubd	%xmm0, %xmm1
	movdqu	%xmm1, (%rdi)
	psubd	%xmm0, %xmm2
	movdqu	%xmm2, 16(%rdi)
	addq	$32, %rdi
	cmpq	%rcx, %rdi
	jb	 .L3
.L2:
	cmpq	%rax, %rdi
	ja	 .L4
	movdqu	(%rdi), %xmm0
	movd	%esi, %xmm1
	pshufd	$0, %xmm1, %xmm1
	psubd	%xmm1, %xmm0
	movdqu	%xmm0, (%rdi)
	addq	$16, %rdi
.L4:
	andl	$7, %edx
	je	 .L0
.L1:
	movl	%edx, %r9d
	cmpl	$8, %edx
	jae	 .L5
	xorl	%ecx, %ecx
	jmp	 .L6
.L5:
	movl	%r9d, %ecx
	andl	$-8, %ecx
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	 .L7
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
	nopl	(%rax)
.L8:
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	movdqu	32(%rdi,%rdx,4), %xmm3
	movdqu	48(%rdi,%rdx,4), %xmm4
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm4
	movdqu	%xmm3, 32(%rdi,%rdx,4)
	movdqu	%xmm4, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L8
	testb	$1, %r8b
	je	 .L9
.L10:
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
.L9:
	cmpq	%r9, %rcx
	je	 .L0
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L6:
	subl	%esi, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r9
	jne	 .L6
.L0:
	retq
.L7:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	 .L10
	jmp	 .L9