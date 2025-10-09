fir:
	.cfi_startproc
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testl	%r8d, %r8d
	jle	 .L0
	movl	%r8d, %r8d
	testl	%ecx, %ecx
	jle	 .L1
	movl	%ecx, %r9d
	movl	%r9d, %r11d
	andl	$-2, %r11d
	movq	$-1, %r10
	xorl	%r14d, %r14d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	addq	$1, %r14
	addq	$1, %r10
	cmpq	%r8, %r14
	je	 .L0
.L2:
	movl	$0, (%rsi,%r14,4)
	xorl	%r15d, %r15d
	cmpl	$1, %ecx
	jne	 .L3
	xorl	%r12d, %r12d
.L6:
	testb	$1, %r9b
	je	 .L4
	movq	%r14, %rbx
	subq	%r12, %rbx
	js	 .L4
	movl	%ebx, %eax
	movl	(%rdx,%r12,4), %ebx
	imull	(%rdi,%rax,4), %ebx
	addl	%ebx, %r15d
	movl	%r15d, (%rsi,%r14,4)
	jmp	 .L4
nopw	%cs:(%rax,%rax)
	nop
.L3:
	movq	%r10, %rax
	xorl	%r12d, %r12d
	jmp	 .L5
	nopl	(%rax,%rax)
.L8:
	addq	$2, %r12
	addq	$-2, %rax
	cmpq	%r12, %r11
	je	 .L6
.L5:
	movq	%rax, %rbx
	incq	%rbx
	js	 .L7
	movl	%ebx, %ebx
	movl	(%rdx,%r12,4), %ebp
	imull	(%rdi,%rbx,4), %ebp
	addl	%ebp, %r15d
	movl	%r15d, (%rsi,%r14,4)
.L7:
	testq	%rax, %rax
	js	 .L8
	movl	%eax, %ebx
	movl	4(%rdx,%r12,4), %ebp
	imull	(%rdi,%rbx,4), %ebp
	addl	%ebp, %r15d
	movl	%r15d, (%rsi,%r14,4)
	jmp	 .L8
.L1:
	shlq	$2, %r8
	movq	%rsi, %rdi
	xorl	%esi, %esi
	movq	%r8, %rdx
	callq	 .L0
.L0:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq