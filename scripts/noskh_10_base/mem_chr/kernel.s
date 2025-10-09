mem_chr:
	.cfi_startproc
	testl	%edx, %edx
	jle	 .L0
	movl	%edx, %r8d
	cmpl	$1, %edx
	jne	 .L1
	xorl	%ecx, %ecx
	xorl	%eax, %eax
.L5:
	testb	$1, %r8b
	je	 .L2
	testq	%rax, %rax
	je	 .L3
.L2:
	retq
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%r8d, %r9d
	andl	$-2, %r9d
	leaq	1(%rdi), %rdx
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	jmp	 .L4
.L8:
	addq	$2, %rcx
	addq	$2, %rdx
	cmpq	%rcx, %r9
	je	 .L5
.L4:
	testq	%rax, %rax
	jne	 .L6
	cmpb	%sil, -1(%rdx)
	je	 .L7
	xorl	%eax, %eax
	nopw	(%rax,%rax)
.L6:
	testq	%rax, %rax
	jne	 .L8
.L9:
	movq	%rdx, %rax
	cmpb	%sil, (%rdx)
	je	 .L8
	xorl	%eax, %eax
	jmp	 .L8
.L7:
	leaq	-1(%rdx), %rax
	testq	%rax, %rax
	jne	 .L8
	jmp	 .L9
.L3:
	leaq	(%rdi,%rcx), %rdx
	xorl	%eax, %eax
	cmpb	%sil, (%rdi,%rcx)
	cmoveq	%rdx, %rax
	retq