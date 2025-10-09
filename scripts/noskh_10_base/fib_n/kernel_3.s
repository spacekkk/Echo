fib_n:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$2, %edi
	jl	 .L0
	addl	$2, %edi
	movl	$1, %ecx
	movl	$1, %eax
	nopw	(%rax,%rax)
.L1:
	movl	%eax, %edx
	subl	%ecx, %edx
	addl	%edx, %eax
	addl	$-1, %edi
	movl	%edx, %ecx
	cmpl	$3, %edi
	ja	 .L1
.L0:
	retq