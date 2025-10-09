min:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$4, %esi
	jb	 .L1
	movl	%esi, %r8d
	movl	$2147483647, %r10d
	movl	$4294967295, %eax
	xorl	%edx, %edx
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L6:
	movl	%ecx, %r10d
.L9:
	leaq	7(%rdx), %rcx
	addq	$4, %rdx
	cmpq	%r8, %rcx
	jae	 .L3
.L2:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	cmovll	%ecx, %r10d
	movl	4(%rdi,%rdx,4), %r9d
	cmovll	%edx, %eax
	cmpl	%r10d, %r9d
	jl	 .L4
	movl	%r10d, %r9d
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r9d, %ecx
	jge	 .L5
.L8:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %r10d
	cmpl	%ecx, %r10d
	jge	 .L6
	jmp	 .L7
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L4:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r9d, %ecx
	jl	 .L8
.L5:
	movl	%r9d, %ecx
	movl	12(%rdi,%rdx,4), %r10d
	cmpl	%ecx, %r10d
	jge	 .L6
.L7:
	leal	3(%rdx), %eax
	jmp	 .L9
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	movl	$4294967295, %eax
	movl	$2147483647, %r10d
.L3:
	movl	%esi, %ecx
	andl	$-4, %ecx
	cmpl	%esi, %ecx
	jge	 .L10
	movslq	%ecx, %rdx
	movslq	%esi, %r9
	movq	%rdx, %r8
	notq	%r8
	addq	%r9, %r8
	movq	%r9, %rsi
	andq	$3, %rsi
	je	 .L11
nopw	%cs:(%rax,%rax)
	nop
.L12:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	cmovll	%ecx, %r10d
	cmovll	%edx, %eax
	addq	$1, %rdx
	addq	$-1, %rsi
	jne	 .L12
.L11:
	cmpq	$3, %r8
	jae	 .L13
	jmp	 .L10
	nop
.L16:
	movl	%esi, %r10d
	addq	$4, %rdx
	cmpq	%r9, %rdx
	je	 .L10
.L13:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	cmovll	%ecx, %r10d
	movl	4(%rdi,%rdx,4), %ecx
	cmovll	%edx, %eax
	cmpl	%r10d, %ecx
	jl	 .L14
	movl	%r10d, %ecx
	movl	8(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	jge	 .L15
.L18:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %r10d
	cmpl	%esi, %r10d
	jge	 .L16
	jmp	 .L17
	nopl	(%rax)
.L14:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	jl	 .L18
.L15:
	movl	%ecx, %esi
	movl	12(%rdi,%rdx,4), %r10d
	cmpl	%esi, %r10d
	jge	 .L16
.L17:
	leal	3(%rdx), %eax
	addq	$4, %rdx
	cmpq	%r9, %rdx
	jne	 .L13
.L10:
	retq