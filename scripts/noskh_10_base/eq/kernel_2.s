eq:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	movq	%rdx, %r9
	shrq	$4, %r9
	testl	%r9d, %r9d
	je	 .L1
	movabsq	$34359738360, %rax
	leaq	(%rax,%r9,8), %r8
	andq	%rax, %r8
	addq	$8, %r8
	movl	$28, %r11d
	xorl	%eax, %eax
.L3:
	movl	-28(%rdi,%r11), %r10d
	cmpl	-28(%rsi,%r11), %r10d
	jne	 .L2
	movl	-24(%rdi,%r11), %ecx
	cmpl	-24(%rsi,%r11), %ecx
	jne	 .L2
	movl	-20(%rdi,%r11), %ecx
	cmpl	-20(%rsi,%r11), %ecx
	jne	 .L2
	movl	-16(%rdi,%r11), %ecx
	cmpl	-16(%rsi,%r11), %ecx
	jne	 .L2
	movl	-12(%rdi,%r11), %ecx
	cmpl	-12(%rsi,%r11), %ecx
	jne	 .L2
	movl	-8(%rdi,%r11), %ecx
	cmpl	-8(%rsi,%r11), %ecx
	jne	 .L2
	movl	-4(%rdi,%r11), %ecx
	cmpl	-4(%rsi,%r11), %ecx
	jne	 .L2
	movl	(%rdi,%r11), %ecx
	cmpl	(%rsi,%r11), %ecx
	jne	 .L2
	addl	$-1, %r9d
	addq	$32, %r11
	testl	%r9d, %r9d
	jne	 .L3
	testb	$8, %dl
	jne	 .L4
.L7:
	andl	$7, %edx
	testq	%rdx, %rdx
	je	 .L5
.L8:
	movl	(%rdi,%r8,4), %ecx
	movb	$1, %al
	cmpl	(%rsi,%r8,4), %ecx
	jne	 .L6
	cmpq	$2, %rdx
	setae	%al
	cmpq	$1, %rdx
	je	 .L6
	movl	4(%rdi,%r8,4), %ecx
	cmpl	4(%rsi,%r8,4), %ecx
	jne	 .L6
	cmpq	$3, %rdx
	setae	%al
	cmpq	$2, %rdx
	je	 .L6
	movl	8(%rdi,%r8,4), %ecx
	cmpl	8(%rsi,%r8,4), %ecx
	jne	 .L6
	cmpq	$4, %rdx
	setae	%al
	cmpq	$3, %rdx
	je	 .L6
	movl	12(%rdi,%r8,4), %ecx
	cmpl	12(%rsi,%r8,4), %ecx
	jne	 .L6
	cmpq	$5, %rdx
	setae	%al
	cmpq	$4, %rdx
	je	 .L6
	movl	16(%rdi,%r8,4), %ecx
	cmpl	16(%rsi,%r8,4), %ecx
	jne	 .L6
	cmpq	$6, %rdx
	setae	%al
	cmpq	$5, %rdx
	je	 .L6
	movl	20(%rdi,%r8,4), %ecx
	cmpl	20(%rsi,%r8,4), %ecx
	jne	 .L6
	cmpq	$7, %rdx
	sete	%al
	cmpq	$6, %rdx
	je	 .L6
	cmpl	$7, %edx
	sete	%cl
	movl	24(%rdi,%r8,4), %eax
	cmpl	24(%rsi,%r8,4), %eax
	setne	%al
	andb	%cl, %al
	jmp	 .L6
.L0:
	movl	$1, %eax
	retq
.L1:
	xorl	%r8d, %r8d
	testb	$8, %dl
	je	 .L7
.L4:
	movl	(%rdi,%r8,4), %ecx
	xorl	%eax, %eax
	cmpl	(%rsi,%r8,4), %ecx
	jne	 .L2
	cmpl	%ecx, 4(%rdi,%r8,4)
	jne	 .L2
	cmpl	4(%rsi,%r8,4), %ecx
	jne	 .L2
	cmpl	%ecx, 8(%rdi,%r8,4)
	jne	 .L2
	cmpl	8(%rsi,%r8,4), %ecx
	jne	 .L2
	cmpl	%ecx, 12(%rdi,%r8,4)
	jne	 .L2
	cmpl	12(%rsi,%r8,4), %ecx
	jne	 .L2
	cmpl	%ecx, 16(%rdi,%r8,4)
	jne	 .L2
	orq	$4, %r8
	andl	$7, %edx
	testq	%rdx, %rdx
	jne	 .L8
.L5:
	xorl	%eax, %eax
.L6:
	xorb	$1, %al
	movzbl	%al, %eax
.L2:
	retq