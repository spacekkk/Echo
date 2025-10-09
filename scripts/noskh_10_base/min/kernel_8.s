min:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	movq	%rsi, %r8
	andq	$-4, %r8
	je	 .L1
	movl	$2147483647, %r10d
	movq	$-1, %rax
	xorl	%ecx, %ecx
	jmp	 .L2
	nopw	(%rax,%rax)
.L6:
	movl	%edx, %r10d
	addq	$4, %rcx
	cmpq	%r8, %rcx
	jae	 .L3
.L2:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	cmovll	%edx, %r10d
	movl	4(%rdi,%rcx,4), %r9d
	cmovlq	%rcx, %rax
	cmpl	%r10d, %r9d
	jl	 .L4
	movl	%r10d, %r9d
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r9d, %edx
	jge	 .L5
.L8:
	leaq	2(%rcx), %rax
	movl	12(%rdi,%rcx,4), %r10d
	cmpl	%edx, %r10d
	jge	 .L6
	jmp	 .L7
.L4:
	leaq	1(%rcx), %rax
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r9d, %edx
	jl	 .L8
.L5:
	movl	%r9d, %edx
	movl	12(%rdi,%rcx,4), %r10d
	cmpl	%edx, %r10d
	jge	 .L6
.L7:
	leaq	3(%rcx), %rax
	addq	$4, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
.L3:
	cmpq	%rsi, %rcx
	jb	 .L9
	jmp	 .L10
.L0:
	movq	$-1, %rax
	retq
.L1:
	xorl	%ecx, %ecx
	movq	$-1, %rax
	movl	$2147483647, %r10d
	cmpq	%rsi, %rcx
	jae	 .L10
.L9:
	movl	%esi, %r9d
	subl	%ecx, %r9d
	movq	%rcx, %r8
	notq	%r8
	addq	%rsi, %r8
	andq	$3, %r9
	je	 .L11
nopw	%cs:(%rax,%rax)
.L12:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	cmovll	%edx, %r10d
	cmovlq	%rcx, %rax
	addq	$1, %rcx
	addq	$-1, %r9
	jne	 .L12
.L11:
	cmpq	$3, %r8
	jae	 .L13
	jmp	 .L10
.L16:
	movl	%edx, %r10d
	addq	$4, %rcx
	cmpq	%rsi, %rcx
	je	 .L10
.L13:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	cmovll	%edx, %r10d
	movl	4(%rdi,%rcx,4), %r8d
	cmovlq	%rcx, %rax
	cmpl	%r10d, %r8d
	jl	 .L14
	movl	%r10d, %r8d
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r8d, %edx
	jge	 .L15
.L18:
	leaq	2(%rcx), %rax
	movl	12(%rdi,%rcx,4), %r10d
	cmpl	%edx, %r10d
	jge	 .L16
	jmp	 .L17
.L14:
	leaq	1(%rcx), %rax
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r8d, %edx
	jl	 .L18
.L15:
	movl	%r8d, %edx
	movl	12(%rdi,%rcx,4), %r10d
	cmpl	%edx, %r10d
	jge	 .L16
.L17:
	leaq	3(%rcx), %rax
	addq	$4, %rcx
	cmpq	%rsi, %rcx
	jne	 .L13
.L10:
	retq