last_zero_idx:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	jle	 .L0
	movl	$0, %r8d
	cmpl	$4, %esi
	jb	 .L1
	leal	-4(%rsi), %r8d
	xorl	%edx, %edx
	xorl	%eax, %eax
	nopl	(%rax)
.L2:
	cmpl	$0, (%rdi,%rdx,4)
	cmovel	%edx, %eax
	cmpl	$0, 4(%rdi,%rdx,4)
	leal	1(%rdx), %ecx
	cmovnel	%eax, %ecx
	leal	2(%rdx), %r9d
	cmpl	$0, 8(%rdi,%rdx,4)
	cmovnel	%ecx, %r9d
	leal	3(%rdx), %eax
	cmpl	$0, 12(%rdi,%rdx,4)
	cmovnel	%r9d, %eax
	addq	$4, %rdx
	cmpq	%r8, %rdx
	jbe	 .L2
	movl	%esi, %r8d
	andl	$-4, %r8d
.L1:
	cmpl	%esi, %r8d
	jge	 .L0
	movl	%r8d, %ecx
	notl	%r8d
	addl	%esi, %r8d
	movl	%esi, %edx
	andl	$3, %edx
	je	 .L3
.L4:
	cmpl	$0, (%rdi,%rcx,4)
	cmovel	%ecx, %eax
	addq	$1, %rcx
	addl	$-1, %edx
	jne	 .L4
.L3:
	cmpl	$3, %r8d
	jb	 .L0
nopw	%cs:(%rax,%rax)
.L5:
	cmpl	$0, (%rdi,%rcx,4)
	cmovel	%ecx, %eax
	cmpl	$0, 4(%rdi,%rcx,4)
	leal	1(%rcx), %edx
	cmovnel	%eax, %edx
	leal	2(%rcx), %r8d
	cmpl	$0, 8(%rdi,%rcx,4)
	cmovnel	%edx, %r8d
	leal	3(%rcx), %eax
	cmpl	$0, 12(%rdi,%rcx,4)
	cmovnel	%r8d, %eax
	addq	$4, %rcx
	cmpl	%esi, %ecx
	jl	 .L5
.L0:
	retq