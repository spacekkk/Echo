dag_src:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$8, %esi
	jae	 .L1
.L5:
	movl	%esi, %ecx
	andl	$-8, %ecx
	movb	$1, %al
	cmpl	%esi, %ecx
	jge	 .L2
	movslq	%ecx, %rdx
	cmpl	$0, (%rdi,%rdx,4)
	je	 .L3
.L0:
	xorl	%eax, %eax
	retq
.L1:
	movl	%esi, %eax
	shrl	$3, %eax
	shlq	$5, %rax
	xorl	%ecx, %ecx
.L4:
	cmpl	$0, (%rdi,%rcx)
	jne	 .L0
	cmpl	$0, 4(%rdi,%rcx)
	jne	 .L0
	cmpl	$0, 8(%rdi,%rcx)
	jne	 .L0
	cmpl	$0, 12(%rdi,%rcx)
	jne	 .L0
	cmpl	$0, 16(%rdi,%rcx)
	jne	 .L0
	cmpl	$0, 20(%rdi,%rcx)
	jne	 .L0
	cmpl	$0, 24(%rdi,%rcx)
	jne	 .L0
	cmpl	$0, 28(%rdi,%rcx)
	jne	 .L0
	addq	$32, %rcx
	cmpq	%rcx, %rax
	jne	 .L4
	jmp	 .L5
.L3:
	movslq	%esi, %rax
	orq	$1, %rdx
	notl	%ecx
	addl	%esi, %ecx
	nopl	(%rax)
.L7:
	movq	%rdx, %rsi
	subl	$1, %ecx
	jb	 .L6
	leaq	1(%rsi), %rdx
	cmpl	$0, (%rdi,%rsi,4)
	je	 .L7
.L6:
	cmpq	%rax, %rsi
	setge	%al
.L2:
	retq