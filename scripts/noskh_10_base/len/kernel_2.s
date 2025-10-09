len:
	.cfi_startproc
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
.L0:
	xorps	%xmm1, %xmm1
	jmp	 .L3
.L1:
	andl	$-4, %ecx
	xorps	%xmm0, %xmm0
	xorl	%edx, %edx
	nopl	(%rax)
.L4:
	movss	(%rdi,%rdx,4), %xmm1
	movss	4(%rdi,%rdx,4), %xmm2
	mulss	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	mulss	%xmm2, %xmm2
	addss	%xmm1, %xmm2
	movss	8(%rdi,%rdx,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm2, %xmm1
	movss	12(%rdi,%rdx,4), %xmm0
	mulss	%xmm0, %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rdx
	cmpq	%rdx, %rcx
	jne	 .L4
.L2:
	testq	%rax, %rax
	je	 .L5
	leaq	(%rdi,%rdx,4), %rcx
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L6:
	movss	(%rcx,%rdx,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	 .L6
.L5:
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jbe	 .L3
	xorps	%xmm1, %xmm1
	ucomiss	%xmm1, %xmm0
	jb	 .L7
	sqrtss	%xmm0, %xmm0
	retq
.L3:
	movaps	%xmm1, %xmm0
	retq
.L7:
	jmp	 <len+0xb4>