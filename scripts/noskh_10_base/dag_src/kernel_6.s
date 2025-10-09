dag_src:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jae	 .L1
.L6:
	movl	%esi, %ecx
	andl	$7, %ecx
	je	 .L2
	andl	$-8, %esi
	movslq	%esi, %rdx
	cmpl	$0, (%rdi,%rdx,4)
	je	 .L3
	cmpl	$2, %ecx
	setae	%al
	cmpl	$1, %ecx
	je	 .L4
	shlq	$2, %rdx
	movq	%rdx, %rsi
	orq	$4, %rsi
	cmpl	$0, (%rdi,%rsi)
	je	 .L4
	cmpl	$3, %ecx
	setae	%al
	cmpl	$2, %ecx
	je	 .L4
	movq	%rdx, %rsi
	orq	$8, %rsi
	cmpl	$0, (%rdi,%rsi)
	je	 .L4
	cmpl	$4, %ecx
	setae	%al
	cmpl	$3, %ecx
	je	 .L4
	movq	%rdx, %rsi
	orq	$12, %rsi
	cmpl	$0, (%rdi,%rsi)
	je	 .L4
	cmpl	$5, %ecx
	setae	%al
	cmpl	$4, %ecx
	je	 .L4
	movq	%rdx, %rsi
	orq	$16, %rsi
	cmpl	$0, (%rdi,%rsi)
	je	 .L4
	cmpl	$6, %ecx
	setae	%al
	cmpl	$5, %ecx
	je	 .L4
	movq	%rdx, %rsi
	orq	$20, %rsi
	cmpl	$0, (%rdi,%rsi)
	je	 .L4
	cmpl	$7, %ecx
	sete	%al
	cmpl	$6, %ecx
	je	 .L4
	xorl	$7, %ecx
	orq	$24, %rdx
	orl	(%rdi,%rdx), %ecx
	sete	%al
.L4:
	xorb	$1, %al
	retq
.L1:
	movl	%esi, %eax
	shrl	$3, %eax
	shlq	$5, %rax
	xorl	%ecx, %ecx
.L5:
	cmpl	$0, (%rdi,%rcx)
	je	 .L0
	cmpl	$0, 4(%rdi,%rcx)
	je	 .L0
	cmpl	$0, 8(%rdi,%rcx)
	je	 .L0
	cmpl	$0, 12(%rdi,%rcx)
	je	 .L0
	cmpl	$0, 16(%rdi,%rcx)
	je	 .L0
	cmpl	$0, 20(%rdi,%rcx)
	je	 .L0
	cmpl	$0, 24(%rdi,%rcx)
	je	 .L0
	cmpl	$0, 28(%rdi,%rcx)
	je	 .L0
	addq	$32, %rcx
	cmpq	%rcx, %rax
	jne	 .L5
	jmp	 .L6
.L0:
	xorl	%eax, %eax
	retq
.L2:
	xorl	%eax, %eax
	xorb	$1, %al
	retq
.L3:
	movb	$1, %al
	xorb	$1, %al
	retq