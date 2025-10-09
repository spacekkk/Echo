reverse_int:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	$10, %edi
	jl	 .L0
	xorl	%eax, %eax
	movl	$3435973837, %ecx
	nop
.L1:
	movl	%edi, %edx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	subl	%edx, %eax
	leal	(%rax,%rax,4), %eax
	leal	(%rdi,%rax,2), %eax
	movl	%edx, %edi
	cmpl	$9, %edx
	ja	 .L1
.L0:
	retq