replace_first:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	cmpq	$8, %rsi
	jae	 .L1
	xorl	%eax, %eax
	jmp	 .L2
.L1:
	movq	%rsi, %rax
	andq	$-8, %rax
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rax), %rcx
	movq	%rcx, %r9
	shrq	$3, %r9
	addq	$1, %r9
	movl	%r9d, %r8d
	andl	$7, %r8d
	cmpq	$56, %rcx
	jae	 .L3
	xorl	%ecx, %ecx
	jmp	 .L4
.L3:
	andq	$-8, %r9
	xorl	%ecx, %ecx
	nop
.L5:
	movdqu	%xmm0, (%rdi,%rcx,4)
	movdqu	%xmm0, 16(%rdi,%rcx,4)
	movdqu	%xmm0, 32(%rdi,%rcx,4)
	movdqu	%xmm0, 48(%rdi,%rcx,4)
	movdqu	%xmm0, 64(%rdi,%rcx,4)
	movdqu	%xmm0, 80(%rdi,%rcx,4)
	movdqu	%xmm0, 96(%rdi,%rcx,4)
	movdqu	%xmm0, 112(%rdi,%rcx,4)
	movdqu	%xmm0, 128(%rdi,%rcx,4)
	movdqu	%xmm0, 144(%rdi,%rcx,4)
	movdqu	%xmm0, 160(%rdi,%rcx,4)
	movdqu	%xmm0, 176(%rdi,%rcx,4)
	movdqu	%xmm0, 192(%rdi,%rcx,4)
	movdqu	%xmm0, 208(%rdi,%rcx,4)
	movdqu	%xmm0, 224(%rdi,%rcx,4)
	movdqu	%xmm0, 240(%rdi,%rcx,4)
	addq	$64, %rcx
	addq	$-8, %r9
	jne	 .L5
.L4:
	testq	%r8, %r8
	je	 .L6
	leaq	(%rdi,%rcx,4), %r9
	addq	$16, %r9
	shlq	$5, %r8
	xorl	%ecx, %ecx
	nopl	(%rax,%rax)
.L7:
	movdqu	%xmm0, -16(%r9,%rcx)
	movdqu	%xmm0, (%r9,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %r8
	jne	 .L7
.L6:
	cmpq	%rsi, %rax
	je	 .L0
	nopl	(%rax,%rax)
.L2:
	movl	%edx, (%rdi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %rsi
	jne	 .L2
.L0:
	retq