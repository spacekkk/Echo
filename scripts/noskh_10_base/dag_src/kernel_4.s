dag_src:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	movq	%rsi, %rcx
	andq	$-8, %rcx
	je	 .L1
	xorl	%edx, %edx
.L3:
	movb	$1, %al
	cmpl	$0, (%rdi,%rdx,4)
	je	 .L2
	cmpl	$0, 4(%rdi,%rdx,4)
	je	 .L2
	cmpl	$0, 8(%rdi,%rdx,4)
	je	 .L2
	cmpl	$0, 12(%rdi,%rdx,4)
	je	 .L2
	cmpl	$0, 16(%rdi,%rdx,4)
	je	 .L2
	cmpl	$0, 20(%rdi,%rdx,4)
	je	 .L2
	cmpl	$0, 24(%rdi,%rdx,4)
	je	 .L2
	cmpl	$0, 28(%rdi,%rdx,4)
	je	 .L2
	addq	$8, %rdx
	cmpq	%rcx, %rdx
	jb	 .L3
.L1:
	andl	$7, %esi
	testq	%rsi, %rsi
	je	 .L0
	cmpl	$0, (%rdi,%rcx,4)
	sete	%al
	je	 .L2
	cmpl	$1, %esi
	je	 .L2
	shlq	$2, %rcx
	movq	%rcx, %rax
	orq	$4, %rax
	cmpl	$0, (%rdi,%rax)
	sete	%al
	je	 .L2
	cmpl	$2, %esi
	je	 .L2
	movq	%rcx, %rax
	orq	$8, %rax
	cmpl	$0, (%rdi,%rax)
	sete	%al
	je	 .L2
	cmpl	$3, %esi
	je	 .L2
	movq	%rcx, %rax
	orq	$12, %rax
	cmpl	$0, (%rdi,%rax)
	sete	%al
	je	 .L2
	cmpl	$4, %esi
	je	 .L2
	movq	%rcx, %rax
	orq	$16, %rax
	cmpl	$0, (%rdi,%rax)
	sete	%al
	je	 .L2
	cmpl	$5, %esi
	je	 .L2
	movq	%rcx, %rax
	orq	$20, %rax
	cmpl	$0, (%rdi,%rax)
	sete	%al
	je	 .L2
	cmpl	$6, %esi
	je	 .L2
	orq	$24, %rcx
	cmpl	$0, (%rdi,%rcx)
	sete	%al
.L2:
	retq
.L0:
	xorl	%eax, %eax
	retq