mean:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %ecx
	leaq	-1(%rcx), %rdx
	movl	%ecx, %eax
	andl	$7, %eax
	cmpq	$7, %rdx
	jae	 .L1
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	jmp	 .L2
.L0:
	xorps	%xmm0, %xmm0
	jmp	 .L3
.L1:
	andl	$-8, %ecx
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	nopl	(%rax)
.L4:
	addss	(%rdi,%rdx,4), %xmm0
	addss	4(%rdi,%rdx,4), %xmm0
	addss	8(%rdi,%rdx,4), %xmm0
	addss	12(%rdi,%rdx,4), %xmm0
	addss	16(%rdi,%rdx,4), %xmm0
	addss	20(%rdi,%rdx,4), %xmm0
	addss	24(%rdi,%rdx,4), %xmm0
	addss	28(%rdi,%rdx,4), %xmm0
	addq	$8, %rdx
	cmpq	%rdx, %rcx
	jne	 .L4
.L2:
	testq	%rax, %rax
	je	 .L3
	leaq	(%rdi,%rdx,4), %rcx
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	addss	(%rcx,%rdx,4), %xmm0
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	 .L5
.L3:
	cvtsi2ss	%esi, %xmm1
	divss	%xmm1, %xmm0
	retq