prod_elts:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	cmpl	$8, %esi
	jae	 .L1
	xorl	%r9d, %r9d
	movl	$1, %eax
	jmp	 .L2
.L0:
	movl	$1, %eax
	jmp	 .L3
.L1:
	movl	$1, %eax
	xorl	%r9d, %r9d
	nopl	(%rax,%rax)
.L4:
	movq	%r9, %rdx
	addq	$8, %r9
	movl	(%rdi,%rdx,4), %ecx
	movl	4(%rdi,%rdx,4), %r10d
	imulq	%rax, %rcx
	movl	8(%rdi,%rdx,4), %eax
	imulq	%r10, %rax
	imulq	%rcx, %rax
	movl	12(%rdi,%rdx,4), %r10d
	movl	16(%rdi,%rdx,4), %r11d
	imulq	%r10, %r11
	movl	20(%rdi,%rdx,4), %ecx
	imulq	%r11, %rcx
	imulq	%rax, %rcx
	movl	24(%rdi,%rdx,4), %r10d
	movl	28(%rdi,%rdx,4), %eax
	imulq	%r10, %rax
	imulq	%rcx, %rax
	addq	$16, %rdx
	cmpq	%r8, %rdx
	jbe	 .L4
.L2:
	cmpl	%esi, %r9d
	jge	 .L3
	movl	%r9d, %edx
	subl	%r9d, %esi
	movq	%rdx, %r9
	notq	%r9
	addq	%r8, %r9
	andq	$7, %rsi
	je	 .L5
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L6:
	movl	(%rdi,%rdx,4), %ecx
	imulq	%rcx, %rax
	addq	$1, %rdx
	addq	$-1, %rsi
	jne	 .L6
.L5:
	cmpq	$7, %r9
	jb	 .L3
	nopw	(%rax,%rax)
.L7:
	movl	(%rdi,%rdx,4), %ecx
	movl	4(%rdi,%rdx,4), %esi
	imulq	%rax, %rcx
	movl	8(%rdi,%rdx,4), %eax
	imulq	%rsi, %rax
	imulq	%rcx, %rax
	movl	12(%rdi,%rdx,4), %ecx
	movl	16(%rdi,%rdx,4), %esi
	imulq	%rcx, %rsi
	movl	20(%rdi,%rdx,4), %ecx
	imulq	%rsi, %rcx
	imulq	%rax, %rcx
	movl	24(%rdi,%rdx,4), %esi
	movl	28(%rdi,%rdx,4), %eax
	imulq	%rsi, %rax
	imulq	%rcx, %rax
	addq	$8, %rdx
	cmpq	%rdx, %r8
	jne	 .L7
.L3:
	retq