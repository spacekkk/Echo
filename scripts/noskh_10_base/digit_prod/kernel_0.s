digit_prod:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jl	 .L0
	movl	$1, %eax
	nop
.L1:
	movslq	%edi, %rcx
	imulq	$1717986919, %rcx, %rdi
	movq	%rdi, %rdx
	shrq	$63, %rdx
	sarq	$34, %rdi
	addl	%edx, %edi
	leal	(%rdi,%rdi), %edx
	leal	(%rdx,%rdx,4), %edx
	movl	%ecx, %esi
	subl	%edx, %esi
	imull	%esi, %eax
	cmpl	$9, %ecx
	jg	 .L1
.L0:
	retq