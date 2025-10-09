subtract_of_min_reverse:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %eax
	andl	$-2, %eax
	je	 .L1
	movl	%eax, %r8d
	leal	-1(%rcx), %r10d
	xorl	%r9d, %r9d
	xorl	%eax, %eax
	nopl	(%rax)
.L2:
	movl	(%rdi,%rax,4), %r11d
	movl	4(%rdi,%rax,4), %ebx
	movslq	%r10d, %r10
	leal	-1(%r10), %ebp
	movslq	%ebp, %rbp
	subl	(%rsi,%r10,4), %r11d
	cmovll	%r9d, %r11d
	subl	(%rsi,%rbp,4), %ebx
	movl	%r11d, (%rdx,%rax,4)
	cmovll	%r9d, %ebx
	movl	%ebx, 4(%rdx,%rax,4)
	addq	$2, %rax
	addl	$-2, %r10d
	cmpq	%r8, %rax
	jb	 .L2
.L1:
	testb	$1, %cl
	je	 .L0
	addl	$-1, %ecx
	movl	(%rdi,%rcx,4), %eax
	xorl	%edi, %edi
	subl	(%rsi), %eax
	cmovll	%edi, %eax
	movl	%eax, (%rdx,%rcx,4)
.L0:
	popq	%rbx
	popq	%rbp
	retq