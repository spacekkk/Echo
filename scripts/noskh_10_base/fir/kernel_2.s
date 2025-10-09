fir:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r10d
	addl	$1, %ecx
	movl	%ecx, %r8d
	andl	$-2, %r8d
	xorl	%r9d, %r9d
	jmp	 .L1
	nopl	(%rax)
.L7:
	addq	$1, %r9
	addq	$4, %rsi
	cmpq	%r10, %r9
	je	 .L0
.L1:
	movl	$0, (%rdi,%r9,4)
	xorl	%r11d, %r11d
	xorl	%ebx, %ebx
	jmp	 .L2
.L5:
	addq	$1, %rbx
	cmpq	%r8, %rbx
	je	 .L3
.L2:
	movq	%rbx, %rax
	cmpq	%r10, %rbx
	jb	 .L4
	leaq	1(%rax), %rbx
	cmpq	%r10, %rbx
	jae	 .L5
	jmp	 .L6
	nopl	(%rax)
.L4:
	movl	(%rdx,%rax,4), %ebx
	imull	(%rsi,%rax,4), %ebx
	addl	%ebx, %r11d
	movl	%r11d, (%rdi,%r9,4)
	leaq	1(%rax), %rbx
	cmpq	%r10, %rbx
	jae	 .L5
.L6:
	movl	4(%rdx,%rax,4), %ebp
	imull	4(%rsi,%rax,4), %ebp
	addl	%ebp, %r11d
	movl	%r11d, (%rdi,%r9,4)
	jmp	 .L5
	nopl	(%rax)
.L3:
	testb	$1, %cl
	je	 .L7
	leaq	2(%rax), %rbx
	cmpq	%r10, %rbx
	jae	 .L7
	movl	8(%rdx,%rax,4), %ebx
	imull	8(%rsi,%rax,4), %ebx
	addl	%ebx, %r11d
	movl	%r11d, (%rdi,%r9,4)
	jmp	 .L7
.L0:
	popq	%rbx
	popq	%rbp
	retq