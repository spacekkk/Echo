sort:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	cmpl	$2, %esi
	jl	 .L0
	je	 .L0
	leal	-1(%rsi), %r8d
	andl	$-2, %r8d
	je	 .L0
	movl	%r8d, %r10d
	movl	$1, %r9d
	jmp	 .L1
	nopw	(%rax,%rax)
.L7:
	addl	$1, %r9d
	cmpl	%esi, %r9d
	je	 .L0
.L1:
	testl	%r8d, %r8d
	je	 .L2
	movl	$1, %eax
	movl	$2, %r11d
	jmp	 .L3
	nop
.L4:
	addq	$2, %rax
	addq	$2, %r11
	cmpq	%r10, %rax
	jae	 .L2
.L3:
	movl	(%rdi,%rax,4), %ecx
	movq	%r11, %rdx
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L5:
	leal	-2(%rdx), %ebx
	movl	(%rdi,%rbx,4), %ebp
	cmpl	%ecx, %ebp
	jle	 .L4
	movl	%ebp, (%rdi,%rdx,4)
	movl	%ecx, (%rdi,%rbx,4)
	addq	$-1, %rdx
	cmpq	$1, %rdx
	jg	 .L5
	jmp	 .L4
	nopl	(%rax)
.L2:
	movl	$2, %edx
	xorl	%r11d, %r11d
	jmp	 .L6
	nopw	(%rax,%rax)
.L8:
	addq	$2, %rdx
	cmpq	%r10, %r11
	jae	 .L7
.L6:
	movq	%r11, %rax
	addq	$2, %r11
	testq	%rax, %rax
	je	 .L8
	movl	8(%rdi,%rax,4), %ecx
	movq	%rdx, %rax
	nopl	(%rax)
.L9:
	movl	-4(%rdi,%rax,4), %ebx
	cmpl	%ecx, %ebx
	jle	 .L8
	movl	%ebx, 4(%rdi,%rax,4)
	movl	%ecx, -4(%rdi,%rax,4)
	movl	-8(%rdi,%rax,4), %ebx
	cmpl	%ecx, %ebx
	jle	 .L8
	movl	%ebx, (%rdi,%rax,4)
	movl	%ecx, -8(%rdi,%rax,4)
	addq	$-2, %rax
	cmpq	$2, %rax
	jg	 .L9
	jmp	 .L8
.L0:
	popq	%rbx
	popq	%rbp
	retq