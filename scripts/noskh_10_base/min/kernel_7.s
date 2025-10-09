min:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	movl	%esi, %r8d
	andl	$-4, %r8d
	je	 .L1
	movl	$4294967295, %eax
	movl	$2147483647, %r10d
	xorl	%ecx, %ecx
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movl	%edx, %r10d
	addq	$4, %rcx
	cmpq	%r8, %rcx
	jae	 .L3
.L2:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	cmovll	%ecx, %eax
	movl	4(%rdi,%rcx,4), %r9d
	cmovll	%edx, %r10d
	cmpl	%r10d, %r9d
	jl	 .L4
	movl	%r10d, %r9d
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r9d, %edx
	jge	 .L5
.L8:
	leal	2(%rcx), %eax
	movl	12(%rdi,%rcx,4), %r10d
	cmpl	%edx, %r10d
	jge	 .L6
	jmp	 .L7
	nop
.L4:
	leal	1(%rcx), %eax
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r9d, %edx
	jl	 .L8
.L5:
	movl	%r9d, %edx
	movl	12(%rdi,%rcx,4), %r10d
	cmpl	%edx, %r10d
	jge	 .L6
.L7:
	leal	3(%rcx), %eax
	addq	$4, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
.L3:
	cmpl	%esi, %r8d
	jb	 .L9
	jmp	 .L10
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	movl	$2147483647, %r10d
	movl	$4294967295, %eax
	cmpl	%esi, %r8d
	jae	 .L10
.L9:
	movl	%esi, %ecx
	movq	%r8, %r9
	notq	%r9
	addq	%rcx, %r9
	movq	%rcx, %rsi
	andq	$3, %rsi
	je	 .L11
	nopl	(%rax)
.L12:
	movl	(%rdi,%r8,4), %edx
	cmpl	%r10d, %edx
	cmovll	%r8d, %eax
	cmovll	%edx, %r10d
	addq	$1, %r8
	addq	$-1, %rsi
	jne	 .L12
.L11:
	cmpq	$3, %r9
	jae	 .L13
	jmp	 .L10
nopw	%cs:(%rax,%rax)
	nop
.L16:
	movl	%esi, %r10d
	addq	$4, %r8
	cmpq	%rcx, %r8
	jae	 .L10
.L13:
	movl	(%rdi,%r8,4), %esi
	cmpl	%r10d, %esi
	cmovll	%r8d, %eax
	movl	4(%rdi,%r8,4), %edx
	cmovll	%esi, %r10d
	cmpl	%r10d, %edx
	jl	 .L14
	movl	%r10d, %edx
	movl	8(%rdi,%r8,4), %esi
	cmpl	%edx, %esi
	jge	 .L15
.L18:
	leal	2(%r8), %eax
	movl	12(%rdi,%r8,4), %r10d
	cmpl	%esi, %r10d
	jge	 .L16
	jmp	 .L17
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L14:
	leal	1(%r8), %eax
	movl	8(%rdi,%r8,4), %esi
	cmpl	%edx, %esi
	jl	 .L18
.L15:
	movl	%edx, %esi
	movl	12(%rdi,%r8,4), %r10d
	cmpl	%esi, %r10d
	jge	 .L16
.L17:
	leal	3(%r8), %eax
	addq	$4, %r8
	cmpq	%rcx, %r8
	jb	 .L13
.L10:
	retq