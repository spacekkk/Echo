w_vec:
	.cfi_startproc
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$8, %ecx
	jb	 .L1
	movl	%ecx, %r8d
	andl	$7, %r8d
	shrl	$3, %ecx
	xorl	%eax, %eax
	nopl	(%rax)
.L2:
	cltq
	movss	(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi,%rax,4), %xmm1
	movss	%xmm1, (%rdx,%rax,4)
	movss	4(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rsi,%rax,4), %xmm1
	movss	%xmm1, 4(%rdx,%rax,4)
	movss	8(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	8(%rsi,%rax,4), %xmm1
	movss	%xmm1, 8(%rdx,%rax,4)
	movss	12(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	12(%rsi,%rax,4), %xmm1
	movss	%xmm1, 12(%rdx,%rax,4)
	movss	16(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	16(%rsi,%rax,4), %xmm1
	movss	%xmm1, 16(%rdx,%rax,4)
	movss	20(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	20(%rsi,%rax,4), %xmm1
	movss	%xmm1, 20(%rdx,%rax,4)
	movss	24(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	24(%rsi,%rax,4), %xmm1
	movss	%xmm1, 24(%rdx,%rax,4)
	movss	28(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	28(%rsi,%rax,4), %xmm1
	movss	%xmm1, 28(%rdx,%rax,4)
	addq	$8, %rax
	addl	$-1, %ecx
	jne	 .L2
	testl	%r8d, %r8d
	je	 .L0
	cltq
	movss	(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi,%rax,4), %xmm1
	movss	%xmm1, (%rdx,%rax,4)
	cmpl	$1, %r8d
	je	 .L0
	movss	4(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rsi,%rax,4), %xmm1
	movss	%xmm1, 4(%rdx,%rax,4)
	cmpl	$2, %r8d
	je	 .L0
	movss	8(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	8(%rsi,%rax,4), %xmm1
	movss	%xmm1, 8(%rdx,%rax,4)
	cmpl	$3, %r8d
	je	 .L0
	movss	12(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	12(%rsi,%rax,4), %xmm1
	movss	%xmm1, 12(%rdx,%rax,4)
	cmpl	$4, %r8d
	je	 .L0
	movss	16(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	16(%rsi,%rax,4), %xmm1
	movss	%xmm1, 16(%rdx,%rax,4)
	cmpl	$5, %r8d
	je	 .L0
	movss	20(%rdi,%rax,4), %xmm1
	mulss	%xmm0, %xmm1
	addss	20(%rsi,%rax,4), %xmm1
	movss	%xmm1, 20(%rdx,%rax,4)
	cmpl	$6, %r8d
	je	 .L0
	mulss	24(%rdi,%rax,4), %xmm0
	addss	24(%rsi,%rax,4), %xmm0
	movss	%xmm0, 24(%rdx,%rax,4)
	retq
.L1:
	movss	(%rdi), %xmm1
	mulss	%xmm0, %xmm1
	addss	(%rsi), %xmm1
	movss	%xmm1, (%rdx)
	cmpl	$1, %ecx
	je	 .L0
	movss	4(%rdi), %xmm1
	mulss	%xmm0, %xmm1
	addss	4(%rsi), %xmm1
	movss	%xmm1, 4(%rdx)
	cmpl	$2, %ecx
	je	 .L0
	movss	8(%rdi), %xmm1
	mulss	%xmm0, %xmm1
	addss	8(%rsi), %xmm1
	movss	%xmm1, 8(%rdx)
	cmpl	$3, %ecx
	je	 .L0
	movss	12(%rdi), %xmm1
	mulss	%xmm0, %xmm1
	addss	12(%rsi), %xmm1
	movss	%xmm1, 12(%rdx)
	cmpl	$4, %ecx
	je	 .L0
	movss	16(%rdi), %xmm1
	mulss	%xmm0, %xmm1
	addss	16(%rsi), %xmm1
	movss	%xmm1, 16(%rdx)
	cmpl	$5, %ecx
	je	 .L0
	movss	20(%rdi), %xmm1
	mulss	%xmm0, %xmm1
	addss	20(%rsi), %xmm1
	movss	%xmm1, 20(%rdx)
	cmpl	$6, %ecx
	je	 .L0
	mulss	24(%rdi), %xmm0
	addss	24(%rsi), %xmm0
	movss	%xmm0, 24(%rdx)
.L0:
	retq