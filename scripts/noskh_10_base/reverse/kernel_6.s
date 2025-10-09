reverse:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %eax
	andl	$-2, %eax
	je	 .L1
	movl	%esi, %r8d
	movl	%eax, %r9d
	leaq	(%rdi,%r8,4), %rdx
	addq	$-4, %rdx
	movl	$1, %eax
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L3:
	addq	$-8, %rdx
	leaq	2(%rax), %rcx
	addq	$1, %rax
	cmpq	%r9, %rax
	movq	%rcx, %rax
	jae	 .L1
.L2:
	movl	-4(%rdi,%rax,4), %r10d
	movl	(%rdx), %ecx
	movl	%ecx, -4(%rdi,%rax,4)
	movl	%r10d, (%rdx)
	cmpq	%r8, %rax
	jae	 .L3
	movl	(%rdi,%rax,4), %r10d
	movl	-4(%rdx), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	%r10d, -4(%rdx)
	jmp	 .L3
.L1:
	testb	$1, %sil
	je	 .L0
	movl	%esi, %eax
	shrl	%eax
	movl	%eax, %ecx
	movl	(%rdi,%rcx,4), %edx
	notl	%eax
	addl	%esi, %eax
	cltq
	movl	(%rdi,%rax,4), %esi
	movl	%esi, (%rdi,%rcx,4)
	movl	%edx, (%rdi,%rax,4)
.L0:
	retq