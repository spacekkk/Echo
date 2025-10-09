sort:
	.cfi_startproc
	cmpl	$2, %esi
	jl	 .L0
	jne	 .L1
	movl	(%rdi), %eax
	movl	4(%rdi), %ecx
	cmpl	%ecx, %eax
	jle	 .L0
	movl	%ecx, (%rdi)
	movl	%eax, 4(%rdi)
	jmp	 .L0
.L1:
	leal	-1(%rsi), %r8d
	xorl	%r9d, %r9d
	movl	$1, %r10d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L4:
	movslq	%ecx, %rax
	movl	%r11d, (%rdi,%rax,4)
	addq	$2, %r10
	addl	$2, %r9d
	cmpl	%r8d, %r9d
	jge	 .L3
.L2:
	movl	(%rdi,%r10,4), %r11d
	movq	%r10, %rcx
	nopl	(%rax,%rax)
.L5:
	leaq	-1(%rcx), %rdx
	movl	%edx, %eax
	movl	(%rdi,%rax,4), %eax
	cmpl	%r11d, %eax
	jle	 .L4
	movl	%eax, (%rdi,%rcx,4)
	leaq	1(%rdx), %rax
	movq	%rdx, %rcx
	cmpq	$1, %rax
	jg	 .L5
	xorl	%ecx, %ecx
	jmp	 .L4
.L3:
	cmpl	$4, %esi
	jl	 .L0
	addl	$-2, %esi
	movl	$1, %r8d
	jmp	 .L6
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L7:
	cltq
	movl	%r9d, (%rdi,%rax,4)
	addq	$1, %r8
	cmpq	%rsi, %r8
	je	 .L0
.L6:
	movl	(%rdi,%r8,4), %r9d
	movq	%r8, %rax
nopw	%cs:(%rax,%rax)
.L8:
	leaq	-1(%rax), %rdx
	movl	%edx, %ecx
	movl	(%rdi,%rcx,4), %ecx
	cmpl	%r9d, %ecx
	jle	 .L7
	movl	%ecx, (%rdi,%rax,4)
	leaq	1(%rdx), %rcx
	movq	%rdx, %rax
	cmpq	$1, %rcx
	jg	 .L8
	xorl	%eax, %eax
	jmp	 .L7
.L0:
	retq