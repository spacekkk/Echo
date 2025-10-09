reverse_int:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	$10, %edi
	jl	 .L0
	xorl	%eax, %eax
	movl	$3435973837, %ecx
	nop
.L1:
	leal	(%rax,%rax,4), %eax
	movl	%edi, %edx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	imull	$-14, %edx, %esi
	addl	%edi, %esi
	leal	(%rax,%rsi,2), %eax
	movl	%edx, %edi
	cmpl	$9, %edx
	ja	 .L1
.L0:
	retq