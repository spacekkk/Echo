len:
	.cfi_startproc
	xorps	%xmm1, %xmm1
	xorps	%xmm0, %xmm0
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %ecx
	leaq	-1(%rcx), %rdx
	movl	%ecx, %eax
	andl	$3, %eax
	cmpq	$3, %rdx
	jae	 .L1
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	jmp	 .L2
.L1:
	andl	$-4, %ecx
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	nop
.L3:
	movss	(%rdi,%rdx,4), %xmm2
	movss	4(%rdi,%rdx,4), %xmm3
	mulss	%xmm2, %xmm2
	addss	%xmm0, %xmm2
	mulss	%xmm3, %xmm3
	addss	%xmm2, %xmm3
	movss	8(%rdi,%rdx,4), %xmm2
	mulss	%xmm2, %xmm2
	addss	%xmm3, %xmm2
	movss	12(%rdi,%rdx,4), %xmm0
	mulss	%xmm0, %xmm0
	addss	%xmm2, %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rcx
	jne	 .L3
.L2:
	testq	%rax, %rax
	je	 .L0
	leaq	(%rdi,%rdx,4), %rcx
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L4:
	movss	(%rcx,%rdx,4), %xmm2
	mulss	%xmm2, %xmm2
	addss	%xmm2, %xmm0
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	 .L4
.L0:
	ucomiss	%xmm1, %xmm0
	jb	 .L5
	sqrtss	%xmm0, %xmm0
	retq
.L5:
	jmp	 <len+0xa5>