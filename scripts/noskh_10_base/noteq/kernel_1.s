noteq:
	.cfi_startproc
	pushq	%rbx
	testq	%rdx, %rdx
	je	 .L0
	cmpq	$8, %rdx
	jb	 .L1
	movq	%rdx, %r10
	shrq	$3, %r10
	cmpq	$2, %r10
	movl	$1, %r8d
	cmovaeq	%r10, %r8
	movl	$1, %eax
	movb	(%rdi), %cl
	cmpb	(%rsi), %cl
	jne	 .L2
	movb	$1, %r9b
	movl	$1, %ecx
.L4:
	movzbl	(%rdi,%rcx), %ebx
	cmpb	(%rsi,%rcx), %bl
	jne	 .L3
	movzbl	1(%rdi,%rcx), %ebx
	cmpb	1(%rsi,%rcx), %bl
	jne	 .L3
	movzbl	2(%rdi,%rcx), %ebx
	cmpb	2(%rsi,%rcx), %bl
	jne	 .L3
	movzbl	3(%rdi,%rcx), %ebx
	cmpb	3(%rsi,%rcx), %bl
	jne	 .L3
	movzbl	4(%rdi,%rcx), %ebx
	cmpb	4(%rsi,%rcx), %bl
	jne	 .L3
	movzbl	5(%rdi,%rcx), %ebx
	cmpb	5(%rsi,%rcx), %bl
	jne	 .L3
	movzbl	6(%rdi,%rcx), %ebx
	cmpb	6(%rsi,%rcx), %bl
	jne	 .L3
	cmpq	%r10, %rax
	setb	%r9b
	cmpq	%rax, %r8
	je	 .L1
	movzbl	31(%rdi,%rcx), %r11d
	leaq	32(%rcx), %rbx
	addq	$1, %rax
	cmpb	31(%rsi,%rcx), %r11b
	movq	%rbx, %rcx
	je	 .L4
.L3:
	testb	$1, %r9b
	je	 .L1
.L2:
	movq	%rdx, %rax
	andq	$-8, %rax
	cmpq	%rdx, %rax
	jae	 .L0
	addq	$-1, %rdx
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L6:
	movl	(%rdi,%rax,4), %r8d
	movl	(%rsi,%rax,4), %ecx
	cmpl	%ecx, %r8d
	jne	 .L5
	leaq	1(%rax), %rbx
	cmpq	%rax, %rdx
	movq	%rbx, %rax
	jne	 .L6
	jmp	 .L5
.L1:
	movq	%rdx, %rax
	andq	$-8, %rax
	cmpq	%rdx, %rax
	jae	 .L0
	addq	$-1, %rdx
	nopw	(%rax,%rax)
.L7:
	movl	(%rdi,%rax,4), %r8d
	movl	(%rsi,%rax,4), %ecx
	cmpl	%ecx, %r8d
	jne	 .L5
	leaq	1(%rax), %rbx
	cmpq	%rax, %rdx
	movq	%rbx, %rax
	jne	 .L7
.L5:
	cmpl	%ecx, %r8d
	setne	%al
	popq	%rbx
	retq
.L0:
	xorl	%eax, %eax
	popq	%rbx
	retq