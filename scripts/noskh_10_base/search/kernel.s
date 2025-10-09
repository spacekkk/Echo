search:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$1, %edx
	jne	 .L1
	movl	$4294967295, %eax
	xorl	%ecx, %ecx
.L5:
	testb	$1, %r8b
	je	 .L2
	cmpl	$-1, %eax
	je	 .L3
.L2:
	retq
.L0:
	movl	$4294967295, %eax
	retq
.L1:
	movl	%r8d, %edx
	andl	$-2, %edx
	movl	$4294967295, %eax
	xorl	%ecx, %ecx
	jmp	 .L4
.L8:
	movl	$4294967295, %eax
	nopl	(%rax)
.L7:
	addq	$2, %rcx
	cmpq	%rcx, %rdx
	je	 .L5
.L4:
	cmpl	$-1, %eax
	jne	 .L6
	movl	%ecx, %eax
	cmpl	%esi, (%rdi,%rcx,4)
	je	 .L6
	movl	$4294967295, %eax
	nopw	(%rax,%rax)
.L6:
	cmpl	$-1, %eax
	jne	 .L7
	cmpl	%esi, 4(%rdi,%rcx,4)
	jne	 .L8
	leal	1(%rcx), %eax
	jmp	 .L7
.L3:
	cmpl	%esi, (%rdi,%rcx,4)
	movl	$4294967295, %eax
	cmovel	%ecx, %eax
	retq