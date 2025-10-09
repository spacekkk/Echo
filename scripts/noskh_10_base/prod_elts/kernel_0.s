prod_elts:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jb	 .L1
	movl	4(%rdi), %eax
	imull	(%rdi), %eax
	imull	8(%rdi), %eax
	imull	12(%rdi), %eax
	imull	16(%rdi), %eax
	imull	20(%rdi), %eax
	imull	24(%rdi), %eax
	imull	28(%rdi), %eax
	retq
.L0:
	movl	$1, %eax
	retq
.L1:
	movl	(%rdi), %eax
	cmpl	$1, %esi
	je	 .L2
	imull	4(%rdi), %eax
	cmpl	$2, %esi
	je	 .L2
	imull	8(%rdi), %eax
	cmpl	$3, %esi
	je	 .L2
	imull	12(%rdi), %eax
	cmpl	$4, %esi
	je	 .L2
	imull	16(%rdi), %eax
	cmpl	$5, %esi
	je	 .L2
	imull	20(%rdi), %eax
	cmpl	$6, %esi
	je	 .L2
	imull	24(%rdi), %eax
.L2:
	retq