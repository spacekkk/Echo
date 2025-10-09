reverse:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %eax
	andl	$-2, %eax
	cmpl	$2, %eax
	je	 .L0
	movl	%esi, %eax
	shrl	%eax
	andl	$2147483646, %eax
	je	 .L1
	movl	%eax, %r8d
	leal	-1(%rsi), %edx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L2:
	movl	(%rdi,%rax,4), %r9d
	movslq	%edx, %rdx
	movl	(%rdi,%rdx,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	%r9d, (%rdi,%rdx,4)
	movl	4(%rdi,%rax,4), %r9d
	leal	-1(%rdx), %ecx
	movslq	%ecx, %r10
	movl	(%rdi,%r10,4), %ecx
	movl	%ecx, 4(%rdi,%rax,4)
	movl	%r9d, (%rdi,%r10,4)
	addq	$2, %rax
	addl	$-2, %edx
	cmpq	%r8, %rax
	jb	 .L2
	testb	$1, %sil
	je	 .L0
.L3:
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
.L1:
	xorl	%eax, %eax
	testb	$1, %sil
	jne	 .L3
	jmp	 .L0