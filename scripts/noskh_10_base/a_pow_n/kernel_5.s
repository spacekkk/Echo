a_pow_n:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	$1, %r8d
	movl	$1, %eax
	movl	%esi, %edx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L1:
	testb	$1, %sil
	movl	%edi, %ecx
	cmovel	%r8d, %ecx
	imull	%ecx, %eax
	imull	%edi, %edi
	sarl	%edx
	cmpl	$1, %esi
	movl	%edx, %esi
	ja	 .L1
	retq
.L0:
	movl	$1, %eax
	retq