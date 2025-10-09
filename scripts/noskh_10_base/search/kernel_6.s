search:
	.cfi_startproc
	movl	$4294967295, %eax
	testl	%esi, %esi
	je	 .L0
	movl	%esi, %r8d
	andl	$-2, %r8d
	cmpl	$1, %esi
	cmovel	%esi, %r8d
	testl	%r8d, %r8d
	je	 .L1
	movl	%r8d, %eax
	addq	$-1, %rax
	movq	%rax, %r9
	shrq	%r9
	addq	$1, %r9
	cmpq	$2, %rax
	jae	 .L2
	movl	$4294967295, %eax
	xorl	%r10d, %r10d
.L5:
	testb	$1, %r9b
	je	 .L3
	cmpl	$-1, %eax
	jne	 .L3
	movl	%r10d, %eax
	cmpl	%edx, (%rdi,%r10,4)
	je	 .L3
	orq	$1, %r10
	cmpl	%edx, (%rdi,%r10,4)
	movl	$4294967295, %eax
	cmovel	%r10d, %eax
.L3:
	cmpl	$-1, %eax
	je	 .L1
.L0:
	retq
.L1:
	movl	$4294967295, %eax
	cmpl	%esi, %r8d
	jae	 .L0
	movl	%r8d, %eax
	cmpl	%edx, (%rdi,%rax,4)
	movl	$4294967295, %eax
	cmovel	%r8d, %eax
	retq
.L2:
	movq	%r9, %rcx
	andq	$-2, %rcx
	movl	$4294967295, %r11d
	xorl	%r10d, %r10d
	movl	$4294967295, %eax
	jmp	 .L4
.L8:
	leal	3(%r10), %eax
	cmpl	%edx, 12(%rdi,%r10,4)
	cmovnel	%r11d, %eax
nopw	%cs:(%rax,%rax)
	nop
.L7:
	addq	$4, %r10
	addq	$-2, %rcx
	je	 .L5
.L4:
	cmpl	$-1, %eax
	je	 .L6
	cmpl	$-1, %eax
	jne	 .L7
.L10:
	cmpl	%edx, 8(%rdi,%r10,4)
	jne	 .L8
	leaq	2(%r10), %rax
	jmp	 .L7
nopw	%cs:(%rax,%rax)
	nopl	(%rax,%rax)
.L6:
	cmpl	%edx, (%rdi,%r10,4)
	jne	 .L9
	movl	%r10d, %eax
	cmpl	$-1, %eax
	jne	 .L7
	jmp	 .L10
.L9:
	leal	1(%r10), %eax
	cmpl	%edx, 4(%rdi,%r10,4)
	cmovnel	%r11d, %eax
	cmpl	$-1, %eax
	jne	 .L7
	jmp	 .L10