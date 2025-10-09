max:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$4, %esi
	jb	 .L1
	movl	%esi, %r9d
	movl	$4294967295, %eax
	movl	$2147483648, %r10d
	xorl	%r8d, %r8d
	jmp	 .L2
nopw	%cs:(%rax,%rax)
	nop
.L6:
	movl	%ecx, %r10d
.L9:
	addq	$4, %r8
	addq	$-4, %r9
	cmpq	$3, %r9
	jle	 .L3
.L2:
	movl	(%rdi,%r8,4), %ecx
	cmpl	%r10d, %ecx
	cmovgl	%r8d, %eax
	movl	4(%rdi,%r8,4), %edx
	cmovgl	%ecx, %r10d
	cmpl	%r10d, %edx
	jg	 .L4
	movl	%r10d, %edx
	movl	8(%rdi,%r8,4), %ecx
	cmpl	%edx, %ecx
	jle	 .L5
.L8:
	leal	2(%r8), %eax
	movl	12(%rdi,%r8,4), %r10d
	cmpl	%ecx, %r10d
	jle	 .L6
	jmp	 .L7
nopw	%cs:(%rax,%rax)
.L4:
	leal	1(%r8), %eax
	movl	8(%rdi,%r8,4), %ecx
	cmpl	%edx, %ecx
	jg	 .L8
.L5:
	movl	%edx, %ecx
	movl	12(%rdi,%r8,4), %r10d
	cmpl	%ecx, %r10d
	jle	 .L6
.L7:
	leal	3(%r8), %eax
	jmp	 .L9
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	xorl	%r8d, %r8d
	movl	$2147483648, %r10d
	movl	$4294967295, %eax
.L3:
	cmpl	%esi, %r8d
	jge	 .L10
	movl	%r8d, %ecx
	movl	%esi, %r9d
	subl	%r8d, %r9d
	notl	%r8d
	addl	%esi, %r8d
	andl	$3, %r9d
	je	 .L11
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L12:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	cmovgl	%ecx, %eax
	cmovgl	%edx, %r10d
	addq	$1, %rcx
	addl	$-1, %r9d
	jne	 .L12
.L11:
	cmpl	$3, %r8d
	jae	 .L13
	jmp	 .L10
	nop
.L16:
	movl	%edx, %r10d
	addq	$4, %rcx
	cmpl	%esi, %ecx
	jge	 .L10
.L13:
	movl	(%rdi,%rcx,4), %edx
	cmpl	%r10d, %edx
	cmovgl	%ecx, %eax
	movl	4(%rdi,%rcx,4), %r8d
	cmovgl	%edx, %r10d
	cmpl	%r10d, %r8d
	jg	 .L14
	movl	%r10d, %r8d
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r8d, %edx
	jle	 .L15
.L18:
	leal	2(%rcx), %eax
	movl	12(%rdi,%rcx,4), %r10d
	cmpl	%edx, %r10d
	jle	 .L16
	jmp	 .L17
	nopl	(%rax)
.L14:
	leal	1(%rcx), %eax
	movl	8(%rdi,%rcx,4), %edx
	cmpl	%r8d, %edx
	jg	 .L18
.L15:
	movl	%r8d, %edx
	movl	12(%rdi,%rcx,4), %r10d
	cmpl	%edx, %r10d
	jle	 .L16
.L17:
	leal	3(%rcx), %eax
	addq	$4, %rcx
	cmpl	%esi, %ecx
	jl	 .L13
.L10:
	retq