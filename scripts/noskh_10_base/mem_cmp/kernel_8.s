mem_cmp:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	cmpl	$1, %edx
	jne	 .L1
	movq	%rsi, %r8
	movq	%rdi, %r9
	jmp	 .L2
.L0:
	xorl	%eax, %eax
	retq
.L1:
	leal	-2(%rdx), %eax
	shrl	%eax
	leaq	(%rdi,%rax), %r9
	addq	$1, %r9
	leaq	(%rsi,%rax), %r8
	addq	$1, %r8
	xorl	%r10d, %r10d
	nopl	(%rax)
.L4:
	movzbl	(%rdi,%r10), %eax
	movzbl	(%rsi,%r10), %ecx
	subl	%ecx, %eax
	jne	 .L3
	addl	$-2, %edx
	addq	$1, %r10
	cmpl	$1, %edx
	ja	 .L4
	xorl	%eax, %eax
	cmpl	$1, %edx
	jne	 .L3
.L2:
	movzbl	(%r9), %eax
	movzbl	(%r8), %ecx
	subl	%ecx, %eax
.L3:
	retq