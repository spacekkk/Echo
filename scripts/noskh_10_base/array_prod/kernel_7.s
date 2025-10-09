array_prod:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	cmpq	$8, %rsi
	jb	 .L1
	movq	%rsi, %r10
	andq	$-8, %r10
	je	 .L2
	movl	$1, %r8d
	xorl	%edx, %edx
.L3:
	movl	(%rdi,%rdx,4), %r9d
	movl	4(%rdi,%rdx,4), %ecx
	imulq	%r9, %rcx
	movl	8(%rdi,%rdx,4), %r9d
	movl	12(%rdi,%rdx,4), %eax
	imulq	%r9, %rax
	imulq	%rcx, %rax
	movl	16(%rdi,%rdx,4), %r9d
	movl	20(%rdi,%rdx,4), %r11d
	imulq	%r9, %r11
	movl	24(%rdi,%rdx,4), %ecx
	imulq	%r11, %rcx
	imulq	%rax, %rcx
	movl	28(%rdi,%rdx,4), %eax
	imulq	%rcx, %rax
	movq	%rax, %rcx
	shrq	$32, %rcx
	imull	%r8d, %eax
	imull	%ecx, %eax
	addq	$8, %rdx
	movl	%eax, %r8d
	cmpq	%r10, %rdx
	jb	 .L3
	jmp	 .L4
.L0:
	movl	$1, %eax
	retq
.L1:
	movl	(%rdi), %eax
	cmpq	$1, %rsi
	je	 .L5
	imull	4(%rdi), %eax
	cmpq	$2, %rsi
	je	 .L5
	imull	8(%rdi), %eax
	cmpq	$3, %rsi
	je	 .L5
	imull	12(%rdi), %eax
	cmpq	$4, %rsi
	je	 .L5
	imull	16(%rdi), %eax
	cmpq	$5, %rsi
	je	 .L5
	imull	20(%rdi), %eax
	cmpq	$6, %rsi
	je	 .L5
	imull	24(%rdi), %eax
	jmp	 .L5
.L2:
	movl	$1, %eax
	jmp	 .L4
	nopl	(%rax,%rax)
.L6:
	imull	(%rdi,%r10,4), %eax
	addq	$1, %r10
.L4:
	cmpq	%rsi, %r10
	jb	 .L6
.L5:
	retq