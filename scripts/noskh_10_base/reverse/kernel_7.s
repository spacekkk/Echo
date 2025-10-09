reverse:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %r8d
	shrl	%r8d
	cmpl	$1, %r8d
	je	 .L0
	movl	%esi, %eax
	movl	%r8d, %r9d
	leaq	(%rdi,%rax,4), %rdx
	addq	$-4, %rdx
	xorl	%eax, %eax
.L1:
	movl	(%rdi,%rax,4), %r10d
	movl	(%rdx), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	%r10d, (%rdx)
	movl	4(%rdi,%rax,4), %r10d
	movl	-4(%rdx), %ecx
	movl	%ecx, 4(%rdi,%rax,4)
	movl	%r10d, -4(%rdx)
	addq	$2, %rax
	addq	$-8, %rdx
	cmpq	%r9, %rax
	jb	 .L1
	testb	$1, %sil
	je	 .L0
	movl	(%rdi,%r9,4), %eax
	notl	%r8d
	addl	%esi, %r8d
	movslq	%r8d, %rcx
	movl	(%rdi,%rcx,4), %edx
	movl	%edx, (%rdi,%r9,4)
	movl	%eax, (%rdi,%rcx,4)
.L0:
	retq