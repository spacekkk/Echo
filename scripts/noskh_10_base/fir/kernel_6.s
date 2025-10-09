fir:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	movl	%r8d, %r9d
	andl	$-2, %r9d
	leaq	4(%rsi), %r10
	xorl	%r11d, %r11d
	jmp	 .L1
	nopl	(%rax)
.L4:
	addq	$1, %r11
	addq	$4, %r10
	cmpq	%r8, %r11
	je	 .L0
.L1:
	movl	$0, (%rdi,%r11,4)
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	cmpl	$1, %ecx
	je	 .L2
	nop
.L3:
	movl	(%rdx,%rbx,4), %ebp
	imull	-4(%r10,%rbx,4), %ebp
	addl	%eax, %ebp
	movl	%ebp, (%rdi,%r11,4)
	movl	4(%rdx,%rbx,4), %eax
	imull	(%r10,%rbx,4), %eax
	addl	%ebp, %eax
	movl	%eax, (%rdi,%r11,4)
	addq	$2, %rbx
	cmpq	%rbx, %r9
	jne	 .L3
.L2:
	testb	$1, %r8b
	je	 .L4
	movl	(%rdx,%rbx,4), %ebp
	addq	%r11, %rbx
	imull	(%rsi,%rbx,4), %ebp
	addl	%ebp, %eax
	movl	%eax, (%rdi,%r11,4)
	jmp	 .L4
.L0:
	popq	%rbx
	popq	%rbp
	retq