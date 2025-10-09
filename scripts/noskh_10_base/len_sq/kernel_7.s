len_sq:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	movq	%rsi, %rcx
	andq	$-4, %rcx
	je	 .L1
	xorps	%xmm0, %xmm0
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movss	(%rdi,%rax,4), %xmm1
	movss	4(%rdi,%rax,4), %xmm2
	mulss	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	mulss	%xmm2, %xmm2
	addss	%xmm1, %xmm2
	movss	8(%rdi,%rax,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm2, %xmm1
	movss	12(%rdi,%rax,4), %xmm0
	mulss	%xmm0, %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rax
	cmpq	%rcx, %rax
	jb	 .L2
	cmpq	%rsi, %rax
	jb	 .L3
	jmp	 .L4
.L0:
	xorps	%xmm0, %xmm0
	retq
.L1:
	xorl	%eax, %eax
	xorps	%xmm0, %xmm0
	cmpq	%rsi, %rax
	jae	 .L4
.L3:
	movl	%esi, %edx
	subl	%eax, %edx
	movq	%rax, %rcx
	notq	%rcx
	addq	%rsi, %rcx
	andq	$3, %rdx
	je	 .L5
	nopl	(%rax,%rax)
.L6:
	movss	(%rdi,%rax,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm1, %xmm0
	addq	$1, %rax
	addq	$-1, %rdx
	jne	 .L6
.L5:
	cmpq	$3, %rcx
	jb	 .L4
	nopl	(%rax)
.L7:
	movss	(%rdi,%rax,4), %xmm1
	movss	4(%rdi,%rax,4), %xmm2
	mulss	%xmm1, %xmm1
	addss	%xmm0, %xmm1
	mulss	%xmm2, %xmm2
	addss	%xmm1, %xmm2
	movss	8(%rdi,%rax,4), %xmm1
	mulss	%xmm1, %xmm1
	addss	%xmm2, %xmm1
	movss	12(%rdi,%rax,4), %xmm0
	mulss	%xmm0, %xmm0
	addss	%xmm1, %xmm0
	addq	$4, %rax
	cmpq	%rax, %rsi
	jne	 .L7
.L4:
	retq