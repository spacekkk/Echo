digit_prod:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$20, %edi
	jl	 .L0
	movl	$1, %eax
	movl	$3435973837, %ecx
nopw	%cs:(%rax,%rax)
	nop
.L1:
	movl	%edi, %edx
	imulq	%rcx, %rdx
	shrq	$35, %rdx
	leal	(%rdx,%rdx), %esi
	leal	(%rsi,%rsi,4), %esi
	subl	%esi, %edi
	imull	%edi, %eax
	movl	%edx, %edi
	cmpl	$19, %edx
	ja	 .L1
.L0:
	retq