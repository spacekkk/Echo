replace_last:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	leal	-1(%rsi), %eax
	movl	(%rdi,%rax,4), %eax
	movl	%esi, %edx
	andl	$-8, %edx
	xorl	%ecx, %ecx
	cmpl	$8, %esi
	cmovael	%edx, %ecx
	andl	$7, %esi
	testl	%ecx, %ecx
	je	 .L1
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	xorl	%edx, %edx
	nopl	(%rax)
.L2:
	movdqu	%xmm0, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
	addq	$16, %rdx
	cmpl	%ecx, %edx
	jl	 .L2
.L1:
	testl	%esi, %esi
	je	 .L0
	movslq	%ecx, %rcx
	movl	%eax, (%rdi,%rcx,4)
	cmpl	$1, %esi
	jbe	 .L0
	shlq	$2, %rcx
	movq	%rcx, %rdx
	orq	$4, %rdx
	movl	%eax, (%rdi,%rdx)
	cmpl	$2, %esi
	je	 .L0
	movq	%rcx, %rdx
	orq	$8, %rdx
	movl	%eax, (%rdi,%rdx)
	cmpl	$4, %esi
	jb	 .L0
	movq	%rcx, %rdx
	orq	$12, %rdx
	movl	%eax, (%rdi,%rdx)
	cmpl	$4, %esi
	je	 .L0
	movq	%rcx, %rdx
	orq	$16, %rdx
	movl	%eax, (%rdi,%rdx)
	cmpl	$6, %esi
	jb	 .L0
	movq	%rcx, %rdx
	orq	$20, %rdx
	movl	%eax, (%rdi,%rdx)
	cmpl	$7, %esi
	jne	 .L0
	orq	$24, %rcx
	movl	%eax, (%rdi,%rcx)
.L0:
	retq