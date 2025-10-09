mem_chr:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdi, %rax
	nopl	(%rax,%rax)
.L2:
	cmpb	%sil, (%rax)
	je	 .L1
	addq	$-1, %rdx
	addq	$1, %rax
	testq	%rdx, %rdx
	jne	 .L2
.L0:
	xorl	%eax, %eax
.L1:
	retq