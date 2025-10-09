max:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$4, %esi
	jae	 .L1
	movl	$2147483648, %r9d
	xorl	%eax, %eax
	xorl	%edx, %edx
	jmp	 .L2
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	leal	-4(%rsi), %r8d
	xorl	%edx, %edx
	movl	$2147483648, %r9d
	xorl	%eax, %eax
	jmp	 .L3
	nop
.L7:
	movl	%ecx, %r9d
	addq	$4, %rdx
	cmpq	%r8, %rdx
	ja	 .L4
.L3:
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r9d, %ecx
	cmovgl	%edx, %eax
	movl	4(%rdi,%rdx,4), %r10d
	cmovgl	%ecx, %r9d
	cmpl	%r9d, %r10d
	jg	 .L5
	movl	%r9d, %r10d
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	jle	 .L6
.L9:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %r9d
	cmpl	%ecx, %r9d
	jle	 .L7
	jmp	 .L8
	nop
.L5:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %ecx
	cmpl	%r10d, %ecx
	jg	 .L9
.L6:
	movl	%r10d, %ecx
	movl	12(%rdi,%rdx,4), %r9d
	cmpl	%ecx, %r9d
	jle	 .L7
.L8:
	leal	3(%rdx), %eax
	addq	$4, %rdx
	cmpq	%r8, %rdx
	jbe	 .L3
.L4:
	movl	%esi, %edx
	andl	$-4, %edx
.L2:
	leal	3(%rsi), %ecx
	testl	%esi, %esi
	cmovnsl	%esi, %ecx
	andl	$-4, %ecx
	subl	%ecx, %esi
	cmpl	$1, %esi
	je	 .L10
	cmpl	$2, %esi
	je	 .L11
	cmpl	$3, %esi
	jne	 .L12
	movl	%edx, %ecx
	movl	(%rdi,%rcx,4), %ecx
	cmpl	%r9d, %ecx
	cmovgl	%edx, %eax
	cmovgl	%ecx, %r9d
	orl	$1, %edx
.L11:
	movslq	%edx, %rdx
	movl	(%rdi,%rdx,4), %ecx
	cmpl	%r9d, %ecx
	cmovgl	%edx, %eax
	cmovgl	%ecx, %r9d
	addl	$1, %edx
.L10:
	movslq	%edx, %rcx
	cmpl	%r9d, (%rdi,%rcx,4)
	cmovlel	%eax, %ecx
	movl	%ecx, %eax
.L12:
	retq