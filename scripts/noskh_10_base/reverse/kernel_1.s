reverse:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %eax
	andl	$-2, %eax
	cmpl	$2, %eax
	je	 .L0
	movl	%esi, %r8d
	shrl	%r8d
	leal	-1(%rsi), %ecx
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L1:
	movl	(%rdi,%rax,4), %r9d
	movslq	%ecx, %rcx
	movl	(%rdi,%rcx,4), %edx
	movl	%edx, (%rdi,%rax,4)
	movl	%r9d, (%rdi,%rcx,4)
	movl	4(%rdi,%rax,4), %r9d
	leal	-1(%rcx), %edx
	movslq	%edx, %r10
	movl	(%rdi,%r10,4), %edx
	movl	%edx, 4(%rdi,%rax,4)
	movl	%r9d, (%rdi,%r10,4)
	addq	$2, %rax
	addl	$-2, %ecx
	cmpq	%r8, %rax
	jb	 .L1
	movl	%esi, %edx
	shrl	$31, %edx
	addl	%esi, %edx
	andl	$-2, %edx
	subl	%edx, %esi
	cmpl	$1, %esi
	jne	 .L0
	movl	(%rdi,%rax,4), %edx
	movslq	%ecx, %rcx
	movl	(%rdi,%rcx,4), %esi
	movl	%esi, (%rdi,%rax,4)
	movl	%edx, (%rdi,%rcx,4)
.L0:
	retq