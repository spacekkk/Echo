last_zero_idx:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	andl	$-4, %r8d
	je	 .L1
	movl	%r8d, %r9d
	movl	$4294967295, %eax
	xorl	%ecx, %ecx
	nopw	(%rax,%rax)
.L2:
	cmpl	$0, (%rdi,%rcx,4)
	cmovel	%ecx, %eax
	cmpl	$0, 4(%rdi,%rcx,4)
	leal	1(%rcx), %edx
	cmovnel	%eax, %edx
	leal	2(%rcx), %r10d
	cmpl	$0, 8(%rdi,%rcx,4)
	cmovnel	%edx, %r10d
	leal	3(%rcx), %eax
	cmpl	$0, 12(%rdi,%rcx,4)
	cmovnel	%r10d, %eax
	addq	$4, %rcx
	cmpq	%r9, %rcx
	jb	 .L2
	cmpl	%esi, %r8d
	jl	 .L3
	jmp	 .L4
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	movl	$4294967295, %eax
	cmpl	%esi, %r8d
	jge	 .L4
.L3:
	movslq	%r8d, %rcx
	movslq	%esi, %r9
	movq	%rcx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rdx
	andq	$3, %rdx
	je	 .L5
nopw	%cs:(%rax,%rax)
.L6:
	cmpl	$0, (%rdi,%rcx,4)
	cmovel	%ecx, %eax
	addq	$1, %rcx
	addq	$-1, %rdx
	jne	 .L6
.L5:
	cmpq	$3, %r8
	jb	 .L4
	nopw	(%rax,%rax)
.L7:
	cmpl	$0, (%rdi,%rcx,4)
	cmovel	%ecx, %eax
	cmpl	$0, 4(%rdi,%rcx,4)
	leal	1(%rcx), %edx
	cmovnel	%eax, %edx
	leal	2(%rcx), %esi
	cmpl	$0, 8(%rdi,%rcx,4)
	cmovnel	%edx, %esi
	leal	3(%rcx), %eax
	cmpl	$0, 12(%rdi,%rcx,4)
	cmovnel	%esi, %eax
	addq	$4, %rcx
	cmpq	%r9, %rcx
	jne	 .L7
.L4:
	retq