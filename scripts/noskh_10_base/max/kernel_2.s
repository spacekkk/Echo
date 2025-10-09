max:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$4, %esi
	jae	 .L1
	xorl	%r8d, %r8d
	movl	$4294967295, %eax
	movl	$2147483648, %r10d
	cmpl	%esi, %r8d
	jl	 .L2
	jmp	 .L3
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	leal	-4(%rsi), %r8d
	movl	$2147483648, %r10d
	movl	$4294967295, %eax
	xorl	%edx, %edx
	jmp	 .L4
	nop
.L8:
	movl	%ecx, %r10d
	addq	$4, %rdx
	cmpq	%r8, %rdx
	ja	 .L5
.L4:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	cmovgl	%ecx, %r10d
	movl	4(%rdi,%rdx,4), %r9d
	cmovgl	%edx, %eax
	cmpl	%r10d, %r9d
	jg	 .L6
	movl	%r10d, %r9d
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r9d, %ecx
	jle	 .L7
.L10:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %r10d
	cmpl	%ecx, %r10d
	jle	 .L8
	jmp	 .L9
	nop
.L6:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r9d, %ecx
	jg	 .L10
.L7:
	movl	%r9d, %ecx
	movl	12(%rdi,%rdx,4), %r10d
	cmpl	%ecx, %r10d
	jle	 .L8
.L9:
	leal	3(%rdx), %eax
	addq	$4, %rdx
	cmpq	%r8, %rdx
	jbe	 .L4
.L5:
	movl	%esi, %r8d
	andl	$-4, %r8d
	cmpl	%esi, %r8d
	jge	 .L3
.L2:
	movl	%r8d, %edx
	notl	%r8d
	addl	%esi, %r8d
	movl	%esi, %r9d
	andl	$3, %r9d
	je	 .L11
	nopw	(%rax,%rax)
.L12:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	cmovgl	%ecx, %r10d
	cmovgl	%edx, %eax
	addq	$1, %rdx
	addl	$-1, %r9d
	jne	 .L12
.L11:
	cmpl	$3, %r8d
	jae	 .L13
	jmp	 .L3
	nop
.L16:
	movl	%ecx, %r10d
	addq	$4, %rdx
	cmpl	%esi, %edx
	jge	 .L3
.L13:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	cmovgl	%ecx, %r10d
	movl	4(%rdi,%rdx,4), %r8d
	cmovgl	%edx, %eax
	cmpl	%r10d, %r8d
	jg	 .L14
	movl	%r10d, %r8d
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r8d, %ecx
	jle	 .L15
.L18:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %r10d
	cmpl	%ecx, %r10d
	jle	 .L16
	jmp	 .L17
	nopl	(%rax)
.L14:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r8d, %ecx
	jg	 .L18
.L15:
	movl	%r8d, %ecx
	movl	12(%rdi,%rdx,4), %r10d
	cmpl	%ecx, %r10d
	jle	 .L16
.L17:
	leal	3(%rdx), %eax
	addq	$4, %rdx
	cmpl	%esi, %edx
	jl	 .L13
.L3:
	retq