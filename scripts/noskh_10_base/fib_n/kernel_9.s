fib_n:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jl	 .L0
	addl	$2, %edi
	movl	$1, %edx
	movl	$1, %ecx
	nopw	(%rax,%rax)
.L1:
	movl	%edx, %eax
	addl	%ecx, %eax
	addl	$-1, %edi
	movl	%ecx, %edx
	movl	%eax, %ecx
	cmpl	$3, %edi
	ja	 .L1
.L0:
	retq