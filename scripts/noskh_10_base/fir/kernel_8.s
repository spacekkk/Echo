fir:
	.cfi_startproc
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r9d
	leaq	4(%rdi), %r8
	xorl	%r11d, %r11d
	movq	%rdx, %r10
	jmp	 .L1
	nopl	(%rax,%rax)
.L2:
	addq	$1, %r11
	addq	$4, %r10
	cmpq	%r9, %r11
	je	 .L0
.L1:
	movl	$0, (%rsi,%r11,4)
	testq	%r11, %r11
	je	 .L2
	cmpq	$1, %r11
	jne	 .L3
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	testb	$1, %r11b
	jne	 .L4
	jmp	 .L5
.L3:
	movq	%r11, %r14
	andq	$-2, %r14
	negq	%r14
	xorl	%ecx, %ecx
	movq	%r8, %rbx
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L6:
	movl	(%r10,%rcx,4), %ebp
	imull	-4(%rbx), %ebp
	addl	%eax, %ebp
	movl	%ebp, (%rsi,%r11,4)
	movl	-4(%r10,%rcx,4), %eax
	imull	(%rbx), %eax
	addl	%ebp, %eax
	movl	%eax, (%rsi,%r11,4)
	addq	$8, %rbx
	addq	$-2, %rcx
	cmpq	%rcx, %r14
	jne	 .L6
	negq	%rcx
	testb	$1, %r11b
	je	 .L5
.L4:
	movq	%r11, %rbx
	subq	%rcx, %rbx
	movl	(%rdx,%rbx,4), %ebx
	imull	(%rdi,%rcx,4), %ebx
	addl	%ebx, %eax
	movl	%eax, (%rsi,%r11,4)
.L5:
	testb	$1, %r11b
	je	 .L2
	movl	(%rdx), %ecx
	imull	(%rdi,%r11,4), %ecx
	addl	%ecx, %eax
	movl	%eax, (%rsi,%r11,4)
	jmp	 .L2
.L0:
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq