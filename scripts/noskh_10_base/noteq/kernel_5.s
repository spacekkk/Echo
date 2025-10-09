noteq:
	.cfi_startproc
	testq	%rdx, %rdx
	je	 .L0
	cmpq	$8, %rdx
	jae	 .L1
	xorl	%r8d, %r8d
.L5:
	andl	$7, %edx
	testq	%rdx, %rdx
	je	 .L0
	movl	(%rdi,%r8,4), %eax
	cmpl	(%rsi,%r8,4), %eax
	sete	%al
	jne	 .L2
	cmpl	$1, %edx
	je	 .L2
	movq	%r8, %rax
	orq	$1, %rax
	movl	(%rdi,%rax,4), %ecx
	cmpl	(%rsi,%rax,4), %ecx
	sete	%al
	jne	 .L2
	cmpl	$2, %edx
	je	 .L2
	movq	%r8, %rax
	orq	$2, %rax
	movl	(%rdi,%rax,4), %ecx
	cmpl	(%rsi,%rax,4), %ecx
	sete	%al
	jne	 .L2
	cmpl	$3, %edx
	je	 .L2
	movq	%r8, %rax
	orq	$3, %rax
	movl	(%rdi,%rax,4), %ecx
	cmpl	(%rsi,%rax,4), %ecx
	sete	%al
	jne	 .L2
	cmpl	$4, %edx
	je	 .L2
	movq	%r8, %rax
	orq	$4, %rax
	movl	(%rdi,%rax,4), %ecx
	cmpl	(%rsi,%rax,4), %ecx
	sete	%al
	jne	 .L2
	cmpl	$5, %edx
	je	 .L2
	movq	%r8, %rax
	orq	$5, %rax
	movl	(%rdi,%rax,4), %ecx
	cmpl	(%rsi,%rax,4), %ecx
	sete	%al
	jne	 .L2
	cmpl	$6, %edx
	je	 .L2
	orq	$6, %r8
	movl	(%rdi,%r8,4), %eax
	cmpl	(%rsi,%r8,4), %eax
	sete	%al
.L2:
	xorb	$1, %al
.L3:
	retq
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movq	%rdx, %r9
	shrq	$3, %r9
	movq	%rdx, %r8
	andq	$-8, %r8
	movl	$28, %r11d
.L4:
	movl	-28(%rdi,%r11), %r10d
	movb	$1, %al
	cmpl	-28(%rsi,%r11), %r10d
	jne	 .L3
	movl	-24(%rdi,%r11), %ecx
	cmpl	-24(%rsi,%r11), %ecx
	jne	 .L3
	movl	-20(%rdi,%r11), %ecx
	cmpl	-20(%rsi,%r11), %ecx
	jne	 .L3
	movl	-16(%rdi,%r11), %ecx
	cmpl	-16(%rsi,%r11), %ecx
	jne	 .L3
	movl	-12(%rdi,%r11), %ecx
	cmpl	-12(%rsi,%r11), %ecx
	jne	 .L3
	movl	-8(%rdi,%r11), %ecx
	cmpl	-8(%rsi,%r11), %ecx
	jne	 .L3
	movl	-4(%rdi,%r11), %ecx
	cmpl	-4(%rsi,%r11), %ecx
	jne	 .L3
	movl	(%rdi,%r11), %ecx
	cmpl	(%rsi,%r11), %ecx
	jne	 .L3
	addq	$32, %r11
	addq	$-1, %r9
	jne	 .L4
	jmp	 .L5