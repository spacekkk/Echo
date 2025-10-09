prod_elts:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	pushq	%rbx
	movl	%esi, %r8d
	cmpl	$8, %esi
	jae	 .L1
	xorl	%r9d, %r9d
	movl	$1, %eax
	movl	$1, %r10d
	jmp	 .L2
.L0:
	movl	$1, %eax
	retq
.L1:
	movl	$1, %r10d
	xorl	%r9d, %r9d
	movl	$1, %eax
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L3:
	movq	%r9, %rcx
	addq	$8, %r9
	movl	(%rdi,%rcx,4), %edx
	movl	4(%rdi,%rcx,4), %r11d
	imulq	%rax, %rdx
	movl	8(%rdi,%rcx,4), %ebx
	imulq	%r11, %rbx
	imulq	%rdx, %rbx
	movl	12(%rdi,%rcx,4), %eax
	imulq	%rbx, %rax
	movl	16(%rdi,%rcx,4), %edx
	imulq	%r10, %rdx
	movl	20(%rdi,%rcx,4), %r10d
	movl	24(%rdi,%rcx,4), %ebx
	imulq	%r10, %rbx
	imulq	%rdx, %rbx
	movl	28(%rdi,%rcx,4), %r10d
	imulq	%rbx, %r10
	addq	$16, %rcx
	cmpq	%r8, %rcx
	jbe	 .L3
.L2:
	cmpl	%esi, %r9d
	jge	 .L4
	movl	%r9d, %ecx
	subl	%r9d, %esi
	movq	%rcx, %r9
	notq	%r9
	addq	%r8, %r9
	andq	$7, %rsi
	je	 .L5
.L6:
	movl	(%rdi,%rcx,4), %edx
	imulq	%rdx, %rax
	addq	$1, %rcx
	addq	$-1, %rsi
	jne	 .L6
.L5:
	cmpq	$7, %r9
	jb	 .L4
	nopw	(%rax,%rax)
.L7:
	movl	(%rdi,%rcx,4), %edx
	movl	4(%rdi,%rcx,4), %esi
	imulq	%rax, %rdx
	movl	8(%rdi,%rcx,4), %eax
	imulq	%rsi, %rax
	imulq	%rdx, %rax
	movl	12(%rdi,%rcx,4), %edx
	movl	16(%rdi,%rcx,4), %esi
	imulq	%rdx, %rsi
	movl	20(%rdi,%rcx,4), %edx
	imulq	%rsi, %rdx
	imulq	%rax, %rdx
	movl	24(%rdi,%rcx,4), %esi
	movl	28(%rdi,%rcx,4), %eax
	imulq	%rsi, %rax
	imulq	%rdx, %rax
	addq	$8, %rcx
	cmpq	%rcx, %r8
	jne	 .L7
.L4:
	imull	%r10d, %eax
	popq	%rbx
	retq