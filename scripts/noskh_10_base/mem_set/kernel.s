mem_set:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	pushq	%rax
	movl	%edx, %edx
	movzbl	%sil, %esi
	callq	 .L1
.L1:
	addq	$8, %rsp
.L0:
	retq