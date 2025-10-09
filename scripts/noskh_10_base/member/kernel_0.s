member:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	leal	-7(%rsi), %ecx
	cmpl	$8, %esi
	movl	$4294967289, %r8d
	cmovael	%ecx, %r8d
	testl	%r8d, %r8d
	jle	 .L1
	xorl	%ecx, %ecx
.L2:
	movb	$1, %al
	cmpl	%edx, (%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 4(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 8(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 12(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 16(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 20(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 24(%rdi,%rcx,4)
	je	 .L0
	cmpl	%edx, 28(%rdi,%rcx,4)
	je	 .L0
	addq	$8, %rcx
	cmpl	%ecx, %r8d
	jg	 .L2
	movl	%ecx, %eax
.L1:
	cmpl	%esi, %eax
	jge	 .L3
	movl	%eax, %ecx
	leaq	(%rdi,%rcx,4), %rcx
	addl	$1, %eax
	movl	%eax, %edi
	nopl	(%rax)
.L4:
	cmpl	%edx, (%rcx)
	sete	%al
	je	 .L0
	addq	$4, %rcx
	leal	1(%rdi), %r8d
	cmpl	%esi, %edi
	movl	%r8d, %edi
	jl	 .L4
.L0:
	retq
.L3:
	xorl	%eax, %eax
	retq