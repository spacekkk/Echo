last_zero_idx:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %eax
	andl	$-4, %eax
	je	 .L1
	movl	%eax, %r8d
	xorl	%edx, %edx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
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
	jb	 .L2
	cmpl	%esi, %edx
	jl	 .L3
	jmp	 .L4
.L0:
	xorl	%eax, %eax
	retq
.L1:
	xorl	%eax, %eax
	xorl	%edx, %edx
	cmpl	%esi, %edx
	jge	 .L4
.L3:
	movl	%edx, %ecx
	movl	%esi, %r8d
	subl	%edx, %esi
	movq	%rcx, %rdx
	notq	%rdx
	addq	%r8, %rdx
	andq	$3, %rsi
	je	 .L5
	nopl	(%rax,%rax)
.L6:
	cmpl	$0, (%rdi,%rcx,4)
	cmovel	%ecx, %eax
	addq	$1, %rcx
	addq	$-1, %rsi
	jne	 .L6
.L5:
	cmpq	$3, %rdx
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
	cmpq	%r8, %rcx
	jne	 .L7
.L4:
	retq