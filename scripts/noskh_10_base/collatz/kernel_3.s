collatz:
	.cfi_startproc
	xorl	%eax, %eax
	cmpl	$2, %edi
	jl	 .L0
	xorl	%eax, %eax
	nopl	(%rax)
.L1:
	addl	$1, %eax
	movl	%edi, %ecx
	shrl	%ecx
	testb	$1, %dil
	leal	1(%rdi,%rdi,2), %edi
	cmovel	%ecx, %edi
	cmpl	$1, %edi
	jg	 .L1
.L0:
	retq