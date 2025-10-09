reverse:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	movl	%esi, %r8d
	shrl	%r8d
	andl	$2147483646, %r8d
	movl	%r8d, %r9d
	je	 .L1
	leal	-2(%rsi), %edx
	xorl	%eax, %eax
	nopl	(%rax)
.L2:
	movl	(%rdi,%rax,4), %r10d
	leal	1(%rdx), %ecx
	movslq	%ecx, %r11
	movl	(%rdi,%r11,4), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	%r10d, (%rdi,%r11,4)
	movl	4(%rdi,%rax,4), %r10d
	movslq	%edx, %rdx
	movl	(%rdi,%rdx,4), %ecx
	movl	%ecx, 4(%rdi,%rax,4)
	movl	%r10d, (%rdi,%rdx,4)
	addq	$2, %rax
	addl	$-2, %edx
	cmpq	%rax, %r9
	jne	 .L2
.L1:
	testb	$2, %sil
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