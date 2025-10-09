ger:
	.cfi_startproc
	testl	%edi, %edi
	jle	 .L0
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	movslq	%r9d, %r10
	movl	%edi, %r9d
	shlq	$2, %r10
	xorl	%r11d, %r11d
	jmp	 .L1
	nopl	(%rax)
.L3:
	addq	$1, %r11
	addq	%r10, %rdx
	cmpq	%r9, %r11
	je	 .L0
.L1:
	movl	$1, %esi
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	leaq	2(%rsi), %rdi
	addq	$1, %rsi
	cmpq	%rax, %rsi
	movq	%rdi, %rsi
	jae	 .L3
.L2:
	movss	(%rcx,%r11,4), %xmm0
	mulss	-4(%r8,%rsi,4), %xmm0
	addss	-4(%rdx,%rsi,4), %xmm0
	movss	%xmm0, -4(%rdx,%rsi,4)
	cmpq	%rax, %rsi
	jae	 .L4
	movss	(%rcx,%r11,4), %xmm0
	mulss	(%r8,%rsi,4), %xmm0
	addss	(%rdx,%rsi,4), %xmm0
	movss	%xmm0, (%rdx,%rsi,4)
	jmp	 .L4
.L0:
	retq