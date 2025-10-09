max:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	xorl	%eax, %eax
	cmpl	$1, %esi
	je	 .L1
	movl	(%rdi), %ecx
	movl	%esi, %eax
	leaq	-1(%rax), %r8
	addq	$-2, %rax
	movl	%r8d, %r9d
	andl	$3, %r9d
	cmpq	$3, %rax
	jae	 .L2
	xorl	%eax, %eax
	movl	$1, %edx
	jmp	 .L3
.L0:
	movl	$4294967295, %eax
	retq
.L2:
	andq	$-4, %r8
	xorl	%eax, %eax
	movl	$1, %edx
	xorl	%r10d, %r10d
	jmp	 .L4
	nopw	(%rax,%rax)
.L7:
	movl	%esi, %ecx
	addq	$4, %rdx
	addq	$4, %r10
	cmpq	%r8, %r10
	je	 .L3
.L4:
	movl	(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	cmovgl	%esi, %ecx
	movl	4(%rdi,%rdx,4), %r11d
	cmovgl	%edx, %eax
	cmpl	%ecx, %r11d
	jg	 .L5
	movl	%ecx, %r11d
	movl	8(%rdi,%rdx,4), %esi
	cmpl	%r11d, %esi
	jle	 .L6
.L9:
	leal	2(%rdx), %eax
	movl	12(%rdi,%rdx,4), %ecx
	cmpl	%esi, %ecx
	jle	 .L7
	jmp	 .L8
	nopl	(%rax)
.L5:
	leal	1(%rdx), %eax
	movl	8(%rdi,%rdx,4), %esi
	cmpl	%r11d, %esi
	jg	 .L9
.L6:
	movl	%r11d, %esi
	movl	12(%rdi,%rdx,4), %ecx
	cmpl	%esi, %ecx
	jle	 .L7
.L8:
	leal	3(%rdx), %eax
	addq	$4, %rdx
	addq	$4, %r10
	cmpq	%r8, %r10
	jne	 .L4
.L3:
	testq	%r9, %r9
	je	 .L1
	nopl	(%rax)
.L10:
	movl	(%rdi,%rdx,4), %esi
	cmpl	%ecx, %esi
	cmovgl	%esi, %ecx
	cmovgl	%edx, %eax
	addq	$1, %rdx
	addq	$-1, %r9
	jne	 .L10
.L1:
	retq