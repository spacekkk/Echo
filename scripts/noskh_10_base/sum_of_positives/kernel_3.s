sum_of_positives:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	cmpl	$1, %ecx
	jne	 .L1
	movl	(%rdi), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	(%rsi), %ecx
	leal	(%rcx,%rax), %esi
	leal	(%rax,%rax), %edi
	cmpl	%ecx, %eax
	cmovll	%esi, %edi
	movl	%edi, (%rdx)
.L0:
	popq	%rbx
	popq	%rbp
	retq
.L1:
	movl	%ecx, %eax
	andl	$-2, %eax
	je	 .L2
	movl	%eax, %r8d
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	jmp	 .L3
nopw	%cs:(%rax,%rax)
	nop
.L6:
	addq	$2, %rax
	cmpq	%r8, %rax
	jae	 .L4
.L3:
	movl	(%rdi,%rax,4), %r10d
	testl	%r10d, %r10d
	jle	 .L5
	movl	(%rsi,%rax,4), %r11d
	leal	(%r11,%r10), %ebx
	leal	(%r10,%r10), %ebp
	cmpl	%r11d, %r10d
	cmovll	%ebx, %ebp
	movslq	%r9d, %r9
	movl	%ebp, (%rdx,%r9,4)
	addl	$1, %r9d
.L5:
	movl	4(%rdi,%rax,4), %r10d
	testl	%r10d, %r10d
	jle	 .L6
	movl	4(%rsi,%rax,4), %ebp
	leal	(%r10,%rbp), %r11d
	leal	(%r10,%r10), %ebx
	cmpl	%ebp, %r10d
	cmovll	%r11d, %ebx
	movslq	%r9d, %r9
	movl	%ebx, (%rdx,%r9,4)
	addl	$1, %r9d
	jmp	 .L6
.L2:
	xorl	%r9d, %r9d
.L4:
	testb	$1, %cl
	je	 .L0
	addl	$-1, %ecx
	movl	(%rdi,%rcx,4), %eax
	testl	%eax, %eax
	jle	 .L0
	movl	(%rsi,%rcx,4), %ecx
	leal	(%rcx,%rax), %esi
	leal	(%rax,%rax), %edi
	cmpl	%ecx, %eax
	cmovll	%esi, %edi
	movslq	%r9d, %rax
	movl	%edi, (%rdx,%rax,4)
	popq	%rbx
	popq	%rbp
	retq