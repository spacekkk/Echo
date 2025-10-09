min:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	leaq	-1(%r8), %rax
	movl	%r8d, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	 .L1
	movl	$4294967295, %eax
	movl	$2147483647, %esi
	xorl	%edx, %edx
	jmp	 .L2
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	andl	$-4, %r8d
	movl	$4294967295, %eax
	movl	$2147483647, %esi
	xorl	%edx, %edx
	jmp	 .L3
	nop
.L6:
	movl	%ecx, %esi
	addq	$4, %rdx
	cmpq	%r8, %rdx
	je	 .L2
.L3:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%esi, %ecx
	cmovll	%edx, %eax
	movl	4(%rdi,%rdx,4), %r10d
	cmovll	%ecx, %esi
	cmpl	%esi, %r10d
	jl	 .L4
	movl	%esi, %r10d
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	jge	 .L5
.L8:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	jge	 .L6
	jmp	 .L7
	nopl	(%rax)
.L4:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	jl	 .L8
.L5:
	movl	%r10d, %ecx
	movl	12(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	jge	 .L6
.L7:
	leal	3(%rdx), %eax
	addq	$4, %rdx
	cmpq	%r8, %rdx
	jne	 .L3
.L2:
	testq	%r9, %r9
	je	 .L9
	nopl	(%rax,%rax)
.L10:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%esi, %ecx
	cmovll	%edx, %eax
	cmovll	%ecx, %esi
	addq	$1, %rdx
	addq	$-1, %r9
	jne	 .L10
.L9:
	retq