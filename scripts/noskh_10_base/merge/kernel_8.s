merge:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	leal	(%r8,%rdx), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	%eax, %r9d
	xorl	%eax, %eax
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	jmp	 .L1
	nopw	(%rax,%rax)
.L5:
	movslq	%r10d, %rbx
	movl	(%rcx,%rbx,4), %ebx
	movl	%ebx, (%rdi,%rax,4)
.L4:
	addl	$1, %r10d
	addq	$1, %rax
	cmpq	%rax, %r9
	je	 .L0
.L1:
	cmpl	%edx, %r11d
	jge	 .L2
	cmpl	%r8d, %r10d
	jge	 .L2
	movslq	%r11d, %rbx
	movl	(%rsi,%rbx,4), %ebx
	movslq	%r10d, %rbp
	movl	(%rcx,%rbp,4), %ebp
	cmpl	%ebp, %ebx
	jl	 .L3
	movl	%ebp, (%rdi,%rax,4)
	jmp	 .L4
nopw	%cs:(%rax,%rax)
	nop
.L2:
	cmpl	%edx, %r11d
	jge	 .L5
	movslq	%r11d, %rbx
	movl	(%rsi,%rbx,4), %ebx
.L3:
	movl	%ebx, (%rdi,%rax,4)
	addl	$1, %r11d
	addq	$1, %rax
	cmpq	%rax, %r9
	jne	 .L1
.L0:
	popq	%rbx
	popq	%rbp
	retq