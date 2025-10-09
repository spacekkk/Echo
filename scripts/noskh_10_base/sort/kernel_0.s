sort:
	.cfi_startproc
	cmpl	$3, %esi
	jl	 .L0
	leal	-1(%rsi), %eax
	leal	-2(%rsi), %r8d
	testb	$1, %al
	cmovel	%eax, %r8d
	movl	$1, %ecx
	xorl	%r10d, %r10d
	jmp	 .L1
.L4:
	addq	$-1, %rax
.L3:
	cltq
	movl	%r11d, (%rdi,%rax,4)
	addq	$2, %r10
	leaq	2(%r9), %rcx
	cmpq	%r8, %rcx
	ja	 .L2
.L1:
	movq	%rcx, %r9
	movl	(%rdi,%rcx,4), %r11d
	movq	%r10, %rax
	testl	%r10d, %r10d
	je	 .L3
	movq	%r10, %rax
	nopl	(%rax)
.L5:
	leal	-1(%rax), %ecx
	movl	(%rdi,%rcx,4), %ecx
	cmpl	%r11d, %ecx
	jle	 .L3
	movl	%ecx, (%rdi,%rax,4)
	leaq	-2(%rax), %rdx
	movl	%edx, %ecx
	andl	$-2, %ecx
	movl	(%rdi,%rcx,4), %ecx
	cmpl	%r11d, %ecx
	jle	 .L4
	movl	%ecx, -4(%rdi,%rax,4)
	leaq	2(%rdx), %rcx
	movq	%rdx, %rax
	cmpq	$2, %rcx
	jg	 .L5
	xorl	%eax, %eax
	jmp	 .L3
.L2:
	leal	2(%r9), %eax
	cmpl	%esi, %eax
	jge	 .L0
	addl	$1, %r9d
	movl	%r9d, %r8d
	leaq	1(%r8), %rcx
	movslq	%r9d, %r10
	movslq	%esi, %r11
	jmp	 .L6
	nop
.L7:
	movslq	%edx, %rdx
	movl	%eax, (%rdi,%rdx,4)
	addq	$2, %rcx
	cmpq	%r11, %rcx
	jge	 .L0
.L6:
	movl	(%rdi,%rcx,4), %eax
	movl	%ecx, %edx
	cmpq	%r8, %rcx
	jbe	 .L7
	movq	%rcx, %rdx
	nopl	(%rax)
.L8:
	movl	-4(%rdi,%rdx,4), %esi
	cmpl	%eax, %esi
	jle	 .L7
	movl	%esi, (%rdi,%rdx,4)
	addq	$-1, %rdx
	cmpq	%r10, %rdx
	jg	 .L8
	movl	%r9d, %edx
	jmp	 .L7
.L0:
	retq