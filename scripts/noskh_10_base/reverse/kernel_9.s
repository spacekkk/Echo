reverse:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %eax
	addq	$-2, %rax
	xorl	%ecx, %ecx
	nopl	(%rax)
.L1:
	movl	(%rdi,%rcx,4), %edx
	movl	4(%rdi,%rax,4), %esi
	movl	%esi, (%rdi,%rcx,4)
	movl	%edx, 4(%rdi,%rax,4)
	addq	$1, %rcx
	leaq	-1(%rax), %rdx
	cmpq	%rax, %rcx
	movq	%rdx, %rax
	jl	 .L1
.L0:
	retq