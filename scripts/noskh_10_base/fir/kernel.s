fir:
	.cfi_startproc
	pushq	%rbp
	pushq	%rbx
	testl	%ecx, %ecx
	jle	 .L0
	movl	%ecx, %r8d
	addl	$1, %ecx
	leaq	(%rdi,%r8,4), %r10
	movl	%ecx, %r9d
	andl	$-2, %r9d
	negq	%r9
	xorl	%r11d, %r11d
	jmp	 .L1
	nop
.L3:
	addq	$1, %r11
	cmpq	%r8, %r11
	je	 .L0
.L1:
	movl	$0, (%rsi,%r11,4)
	xorl	%ebx, %ebx
	movq	%rdx, %rdi
	xorl	%eax, %eax
	nopl	(%rax,%rax)
.L2:
	movl	(%r10,%rbx,4), %ebp
	imull	(%rdi), %ebp
	addl	%eax, %ebp
	movl	%ebp, (%rsi,%r11,4)
	movl	-4(%r10,%rbx,4), %eax
	imull	4(%rdi), %eax
	addl	%ebp, %eax
	movl	%eax, (%rsi,%r11,4)
	addq	$8, %rdi
	addq	$-2, %rbx
	cmpq	%rbx, %r9
	jne	 .L2
	testb	$1, %cl
	je	 .L3
	movl	(%r10,%rbx,4), %ebx
	imull	(%rdi), %ebx
	addl	%ebx, %eax
	movl	%eax, (%rsi,%r11,4)
	jmp	 .L3
.L0:
	popq	%rbx
	popq	%rbp
	retq