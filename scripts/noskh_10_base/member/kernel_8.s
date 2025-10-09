member:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jae	 .L1
	xorl	%r8d, %r8d
.L4:
	andl	$7, %esi
	je	 .L0
	cmpl	%edx, (%rdi,%r8,4)
	sete	%al
	je	 .L2
	cmpl	$2, %esi
	jb	 .L2
	shlq	$2, %r8
	movq	%r8, %rax
	orq	$4, %rax
	cmpl	%edx, (%rdi,%rax)
	sete	%al
	je	 .L2
	cmpl	$3, %esi
	jb	 .L2
	movq	%r8, %rax
	orq	$8, %rax
	cmpl	%edx, (%rdi,%rax)
	sete	%al
	je	 .L2
	cmpl	$4, %esi
	jb	 .L2
	movq	%r8, %rax
	orq	$12, %rax
	cmpl	%edx, (%rdi,%rax)
	sete	%al
	je	 .L2
	cmpl	$5, %esi
	jb	 .L2
	movq	%r8, %rax
	orq	$16, %rax
	cmpl	%edx, (%rdi,%rax)
	sete	%al
	je	 .L2
	cmpl	$6, %esi
	jb	 .L2
	movq	%r8, %rax
	orq	$20, %rax
	cmpl	%edx, (%rdi,%rax)
	sete	%al
	je	 .L2
	cmpl	$7, %esi
	jne	 .L2
	orq	$24, %r8
	cmpl	%edx, (%rdi,%r8)
	sete	%al
.L2:
	retq
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%esi, %ecx
	shrl	$3, %ecx
	addl	$1, %ecx
	xorl	%r8d, %r8d
.L3:
	movb	$1, %al
	cmpl	%edx, (%rdi,%r8,4)
	je	 .L2
	cmpl	%edx, 4(%rdi,%r8,4)
	je	 .L2
	cmpl	%edx, 8(%rdi,%r8,4)
	je	 .L2
	cmpl	%edx, 12(%rdi,%r8,4)
	je	 .L2
	cmpl	%edx, 16(%rdi,%r8,4)
	je	 .L2
	cmpl	%edx, 20(%rdi,%r8,4)
	je	 .L2
	cmpl	%edx, 24(%rdi,%r8,4)
	je	 .L2
	cmpl	%edx, 28(%rdi,%r8,4)
	je	 .L2
	addq	$8, %r8
	addl	$-1, %ecx
	cmpl	$1, %ecx
	jg	 .L3
	jmp	 .L4