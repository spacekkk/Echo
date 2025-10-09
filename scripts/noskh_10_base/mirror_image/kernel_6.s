mirror_image:
	.cfi_startproc
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movl	$1, %eax
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	andl	$-8, %r8d
	cmpl	$8, %edx
	cmovbl	%edx, %r8d
	testl	%r8d, %r8d
	je	 .L0
	movl	%r8d, %r9d
	leal	-1(%rdx), %r11d
	movl	$1, %eax
	xorl	%r10d, %r10d
	xorl	%ecx, %ecx
	jmp	 .L1
	nopl	(%rax,%rax)
.L3:
	addq	$8, %rcx
	addl	$-8, %r11d
	cmpq	%r9, %rcx
	jae	 .L2
.L1:
	movl	%eax, %r14d
	movl	(%rdi,%rcx,4), %ebp
	movslq	%r11d, %rbx
	movl	$0, %eax
	cmpl	(%rsi,%rbx,4), %ebp
	jne	 .L3
	movl	4(%rdi,%rcx,4), %ebx
	movl	%ecx, %eax
	xorl	$-2, %eax
	addl	%edx, %eax
	movslq	%eax, %rbp
	movl	$0, %eax
	cmpl	(%rsi,%rbp,4), %ebx
	jne	 .L3
	movl	8(%rdi,%rcx,4), %ebx
	movl	%ecx, %eax
	xorl	$-3, %eax
	addl	%edx, %eax
	movslq	%eax, %rbp
	movl	$0, %eax
	cmpl	(%rsi,%rbp,4), %ebx
	jne	 .L3
	movl	12(%rdi,%rcx,4), %ebx
	movl	%ecx, %eax
	xorl	$-4, %eax
	addl	%edx, %eax
	movslq	%eax, %rbp
	movl	$0, %eax
	cmpl	(%rsi,%rbp,4), %ebx
	jne	 .L3
	movl	16(%rdi,%rcx,4), %ebx
	movl	%ecx, %eax
	xorl	$-5, %eax
	addl	%edx, %eax
	movslq	%eax, %rbp
	movl	$0, %eax
	cmpl	(%rsi,%rbp,4), %ebx
	jne	 .L3
	movl	20(%rdi,%rcx,4), %ebx
	movl	%ecx, %eax
	xorl	$-6, %eax
	addl	%edx, %eax
	movslq	%eax, %rbp
	movl	$0, %eax
	cmpl	(%rsi,%rbp,4), %ebx
	jne	 .L3
	movl	24(%rdi,%rcx,4), %ebx
	movl	%ecx, %eax
	xorl	$-7, %eax
	addl	%edx, %eax
	movslq	%eax, %rbp
	movl	$0, %eax
	cmpl	(%rsi,%rbp,4), %ebx
	jne	 .L3
	movl	28(%rdi,%rcx,4), %eax
	movl	%ecx, %ebx
	xorl	$-8, %ebx
	addl	%edx, %ebx
	movslq	%ebx, %rbx
	cmpl	(%rsi,%rbx,4), %eax
	cmovnel	%r10d, %r14d
	movl	%r14d, %eax
	jmp	 .L3
.L2:
	testl	%r8d, %r8d
	je	 .L0
	addl	$-1, %edx
	xorl	%ecx, %ecx
	nopw	(%rax,%rax)
.L5:
	movl	(%rdi,%rcx,4), %ebp
	movslq	%edx, %rbx
	cmpl	(%rsi,%rbx,4), %ebp
	jne	 .L4
	addq	$1, %rcx
	addl	$-1, %edx
	cmpq	%rcx, %r9
	jne	 .L5
.L0:
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.L4:
	xorl	%eax, %eax
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq