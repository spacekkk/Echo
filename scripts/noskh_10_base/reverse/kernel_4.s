reverse:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %r8d
	shrl	%r8d
	movl	%esi, %eax
	andl	$-2, %eax
	movl	%r8d, %r9d
	cmpl	$2, %eax
	je	 .L1
	leal	-1(%rsi), %edx
	xorl	%eax, %eax
	nopl	(%rax)
.L2:
	cmpq	%rax, %r9
	je	 .L1
	movl	(%rdi,%rax,4), %r10d
	movslq	%edx, %rdx
	movl	(%rdi,%rdx,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	%r10d, (%rdi,%rdx,4)
	addq	$1, %rax
	movl	%edx, %ecx
	addl	$-1, %edx
	cmpq	%rcx, %rax
	jne	 .L2
.L1:
	movl	%esi, %eax
	shrl	$31, %eax
	addl	%esi, %eax
	andl	$-2, %eax
	movl	%esi, %ecx
	subl	%eax, %ecx
	cmpl	$1, %ecx
	jne	 .L0
	movl	(%rdi,%r9,4), %eax
	notl	%r8d
	addl	%esi, %r8d
	movslq	%r8d, %rcx
	movl	(%rdi,%rcx,4), %edx
	movl	%edx, (%rdi,%r9,4)
	movl	%eax, (%rdi,%rcx,4)
.L0:
	retq