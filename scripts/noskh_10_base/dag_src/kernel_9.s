dag_src:
	.cfi_startproc
	xorl	%eax, %eax
	testl	%esi, %esi
	je	 .L0
	movl	%esi, %ecx
	andl	$-8, %ecx
	je	 .L1
	xorl	%edx, %edx
.L2:
	movb	$1, %al
	cmpl	$0, (%rdi,%rdx,4)
	jne	 .L0
	cmpl	$0, 4(%rdi,%rdx,4)
	jne	 .L0
	cmpl	$0, 8(%rdi,%rdx,4)
	jne	 .L0
	cmpl	$0, 12(%rdi,%rdx,4)
	jne	 .L0
	cmpl	$0, 16(%rdi,%rdx,4)
	jne	 .L0
	cmpl	$0, 20(%rdi,%rdx,4)
	jne	 .L0
	cmpl	$0, 24(%rdi,%rdx,4)
	jne	 .L0
	cmpl	$0, 28(%rdi,%rdx,4)
	jne	 .L0
	addq	$8, %rdx
	cmpl	%edx, %ecx
	ja	 .L2
	movl	%edx, %eax
.L1:
	cmpl	%esi, %eax
	jae	 .L3
	movl	%eax, %eax
	addl	$-1, %esi
	nopl	(%rax,%rax)
.L5:
	movl	(%rdi,%rax,4), %ecx
	testl	%ecx, %ecx
	jne	 .L4
	leaq	1(%rax), %rdx
	cmpl	%eax, %esi
	movq	%rdx, %rax
	jne	 .L5
.L4:
	testl	%ecx, %ecx
	setne	%al
.L0:
	retq
.L3:
	xorl	%eax, %eax
	retq