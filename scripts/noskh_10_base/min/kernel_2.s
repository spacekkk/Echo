min:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%ecx, %ecx
	movl	$4294967295, %eax
	movl	$2147483647, %r9d
	cmpl	$4, %esi
	jb	 .L1
	movl	%esi, %edx
	andl	$-4, %edx
	je	 .L1
	movl	%edx, %r8d
	movl	$2147483647, %r9d
	movl	$4294967295, %eax
	xorl	%ecx, %ecx
	jmp	 .L2
	nopl	(%rax,%rax)
.L5:
	movl	%edx, %r9d
	addq	$4, %rcx
	cmpq	%r8, %rcx
	jae	 .L1
.L2:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r9d, %edx
	cmovll	%edx, %r9d
	movl	4(%rdi,%rcx,4), %r10d
	cmovll	%ecx, %eax
	cmpl	%r9d, %r10d
	jl	 .L3
	movl	%r9d, %r10d
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	jge	 .L4
.L7:
	leal	2(%rcx), %eax
	movl	12(%rdi,%rcx,4), %r9d
	cmpl	%edx, %r9d
	jge	 .L5
	jmp	 .L6
	nop
.L3:
	leal	1(%rcx), %eax
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	jl	 .L7
.L4:
	movl	%r10d, %edx
	movl	12(%rdi,%rcx,4), %r9d
	cmpl	%edx, %r9d
	jge	 .L5
.L6:
	leal	3(%rcx), %eax
	addq	$4, %rcx
	cmpq	%r8, %rcx
	jb	 .L2
.L1:
	cmpl	%esi, %ecx
	jge	 .L8
	movl	%ecx, %edx
	movl	%esi, %r8d
	subl	%ecx, %esi
	movq	%rdx, %r10
	notq	%r10
	addq	%r8, %r10
	andq	$3, %rsi
	je	 .L9
nopw	%cs:(%rax,%rax)
	nopl	(%rax)
.L10:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r9d, %ecx
	cmovll	%ecx, %r9d
	cmovll	%edx, %eax
	addq	$1, %rdx
	addq	$-1, %rsi
	jne	 .L10
.L9:
	cmpq	$3, %r10
	jae	 .L11
	jmp	 .L8
	nop
.L14:
	movl	%esi, %r9d
	addq	$4, %rdx
	cmpq	%r8, %rdx
	je	 .L8
.L11:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r9d, %ecx
	cmovll	%ecx, %r9d
	movl	4(%rdi,%rdx,4), %ecx
	cmovll	%edx, %eax
	cmpl	%r9d, %ecx
	jl	 .L12
	movl	%r9d, %ecx
	movl	8(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	jge	 .L13
.L16:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %r9d
	cmpl	%esi, %r9d
	jge	 .L14
	jmp	 .L15
	nopl	(%rax)
.L12:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	jl	 .L16
.L13:
	movl	%ecx, %esi
	movl	12(%rdi,%rdx,4), %r9d
	cmpl	%esi, %r9d
	jge	 .L14
.L15:
	leal	3(%rdx), %eax
	addq	$4, %rdx
	cmpq	%r8, %rdx
	jne	 .L11
.L8:
	retq
.L0:
	movl	$4294967295, %eax
	retq