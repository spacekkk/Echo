fir:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r9d
	addl	$-1, %ecx
	leaq	4(%rdx), %r8
	xorl	%r15d, %r15d
	movq	%rsi, %r10
	jmp	 .L1
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	addq	$1, %r15
	addq	$4, %r10
	cmpq	%r9, %r15
	je	 .L0
.L1:
	cmpl	%ecx, %r15d
	movl	%ecx, %eax
	cmovbl	%r15d, %eax
	leal	1(%rax), %r11d
	movl	$0, (%rdi,%r15,4)
	testl	%eax, %eax
	je	 .L2
	movl	%r11d, %r14d
	andl	$-2, %r14d
	negq	%r14
	xorl	%r12d, %r12d
	movq	%r8, %rax
	xorl	%ebp, %ebp
	nopl	(%rax)
.L3:
	movl	-4(%rax), %ebx
	imull	(%r10,%r12,4), %ebx
	addl	%ebp, %ebx
	movl	%ebx, (%rdi,%r15,4)
	movl	(%rax), %ebp
	imull	-4(%r10,%r12,4), %ebp
	addl	%ebx, %ebp
	movl	%ebp, (%rdi,%r15,4)
	addq	$-2, %r12
	addq	$8, %rax
	cmpq	%r12, %r14
	jne	 .L3
	negq	%r12
	testb	$1, %r11b
	je	 .L4
	jmp	 .L5
nopw	%cs:(%rax,%rax)
	nop
.L2:
	xorl	%ebp, %ebp
	xorl	%r12d, %r12d
	testb	$1, %r11b
	je	 .L4
.L5:
	movq	%r15, %rax
	subq	%r12, %rax
	movl	(%rdx,%r12,4), %ebx
	imull	(%rsi,%rax,4), %ebx
	addl	%ebx, %ebp
	movl	%ebp, (%rdi,%r15,4)
	jmp	 .L4
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq