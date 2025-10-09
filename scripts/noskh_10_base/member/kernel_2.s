member:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	subl	$8, %r8d
	jae	 .L1
	cmpl	%esi, %eax
	jge	 .L2
.L5:
	movl	%eax, %ecx
	leaq	(%rdi,%rcx,4), %rcx
	addl	$1, %eax
	movl	%eax, %edi
	nop
.L3:
	cmpl	%edx, (%rcx)
	sete	%al
	je	 .L0
	addq	$4, %rcx
	leal	1(%rdi), %r8d
	cmpl	%esi, %edi
	movl	%r8d, %edi
	jl	 .L3
.L0:
	retq
.L1:
	xorl	%ecx, %ecx
.L4:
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
	jge	 .L4
	movl	%ecx, %eax
	cmpl	%esi, %eax
	jl	 .L5
.L2:
	xorl	%eax, %eax
	retq