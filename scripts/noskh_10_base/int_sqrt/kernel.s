int_sqrt:
	.cfi_startproc
	testl	%edi, %edi
	js	 .L0
	movl	$4294967295, %ecx
	movl	$4294967295, %eax
	nop
.L1:
	addl	$1, %eax
	subl	%eax, %edi
	addl	%ecx, %edi
	leal	-1(%rcx), %ecx
	jns	 .L1
	retq
.L0:
	movl	$4294967295, %eax
	retq