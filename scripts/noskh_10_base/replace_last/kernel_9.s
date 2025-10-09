replace_last:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	cmpl	$1, %esi
	je	 .L0
	addl	$-1, %esi
	movl	(%rdi,%rsi,4), %r9d
	cmpl	$8, %esi
	jae	 .L1
	xorl	%ecx, %ecx
	jmp	 .L2
.L1:
	movl	%esi, %ecx
	andl	$-8, %ecx
	movd	%r9d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rcx), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r8d
	andl	$7, %r8d
	cmpq	$56, %rax
	jae	 .L3
	xorl	%eax, %eax
	jmp	 .L4
.L3:
	andq	$-8, %rdx
	xorl	%eax, %eax
	nopl	(%rax)
.L5:
	movdqu	%xmm0, (%rdi,%rax,4)
	movdqu	%xmm0, 16(%rdi,%rax,4)
	movdqu	%xmm0, 32(%rdi,%rax,4)
	movdqu	%xmm0, 48(%rdi,%rax,4)
	movdqu	%xmm0, 64(%rdi,%rax,4)
	movdqu	%xmm0, 80(%rdi,%rax,4)
	movdqu	%xmm0, 96(%rdi,%rax,4)
	movdqu	%xmm0, 112(%rdi,%rax,4)
	movdqu	%xmm0, 128(%rdi,%rax,4)
	movdqu	%xmm0, 144(%rdi,%rax,4)
	movdqu	%xmm0, 160(%rdi,%rax,4)
	movdqu	%xmm0, 176(%rdi,%rax,4)
	movdqu	%xmm0, 192(%rdi,%rax,4)
	movdqu	%xmm0, 208(%rdi,%rax,4)
	movdqu	%xmm0, 224(%rdi,%rax,4)
	movdqu	%xmm0, 240(%rdi,%rax,4)
	addq	$64, %rax
	addq	$-8, %rdx
	jne	 .L5
.L4:
	testq	%r8, %r8
	je	 .L6
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
	nopl	(%rax,%rax)
.L7:
	movdqu	%xmm0, -16(%rax,%rdx)
	movdqu	%xmm0, (%rax,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	 .L7
.L6:
	cmpq	%rsi, %rcx
	je	 .L0
	nopl	(%rax)
.L2:
	movl	%r9d, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rsi
	jne	 .L2
.L0:
	retq