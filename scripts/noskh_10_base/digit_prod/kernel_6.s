digit_prod:
	.cfi_startproc
	movl	$1, %eax
	cmpl	$20, %edi
	jl	 .L0
	movl	$1, %eax
	movl	$3435973837, %r8d
nopw	%cs:(%rax,%rax)
	nop
.L1:
	movl	%edi, %edx
	imulq	%r8, %rdx
	shrq	$35, %rdx
	leal	(%rdx,%rdx), %esi
	leal	(%rsi,%rsi,4), %esi
	movl	%edi, %ecx
	subl	%esi, %ecx
	imull	%ecx, %eax
	cmpl	$199, %edi
	movl	%edx, %edi
	ja	 .L1
.L0:
	retq