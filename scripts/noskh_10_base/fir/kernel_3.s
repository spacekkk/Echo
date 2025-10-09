fir:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	movl	%r8d, %r9d
	andl	$-2, %r9d
	leaq	4(%rsi), %r10
	movl	$1, %r11d
	xorl	%r14d, %r14d
	jmp	 .L1
	nopw	(%rax,%rax)
.L3:
	addq	$1, %r14
	addq	$4, %r10
	addq	$1, %r11
	cmpq	%r8, %r14
	je	 .L0
.L1:
	movl	$0, (%rdi,%r14,4)
	xorl	%ebx, %ebx
	xorl	%eax, %eax
	cmpl	$1, %ecx
	jne	 .L2
.L4:
	testb	$1, %r8b
	je	 .L3
	leaq	(%rax,%r14), %r15
	cmpl	%ecx, %r15d
	jge	 .L3
	movl	(%rdx,%rax,4), %eax
	imull	(%rsi,%r15,4), %eax
	addl	%eax, %ebx
	movl	%ebx, (%rdi,%r14,4)
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nop
.L6:
	addq	$2, %rax
	cmpq	%rax, %r9
	je	 .L4
.L2:
	leal	(%r14,%rax), %ebp
	cmpl	%ecx, %ebp
	jl	 .L5
	leal	(%r11,%rax), %ebp
	cmpl	%ecx, %ebp
	jge	 .L6
	jmp	 .L7
	nopl	(%rax,%rax)
.L5:
	movl	(%rdx,%rax,4), %ebp
	imull	-4(%r10,%rax,4), %ebp
	addl	%ebp, %ebx
	movl	%ebx, (%rdi,%r14,4)
	leal	(%r11,%rax), %ebp
	cmpl	%ecx, %ebp
	jge	 .L6
.L7:
	movl	4(%rdx,%rax,4), %ebp
	imull	(%r10,%rax,4), %ebp
	addl	%ebp, %ebx
	movl	%ebx, (%rdi,%r14,4)
	jmp	 .L6
.L0:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq