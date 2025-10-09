replace_last:
	.cfi_startproc
	testl	%esi, %esi
	jle	 .L0
	leal	-1(%rsi), %eax
	movl	(%rdi,%rax,4), %r9d
	movl	%esi, %ecx
	cmpl	$8, %esi
	jae	 .L1
	xorl	%edx, %edx
	jmp	 .L2
.L1:
	movl	%ecx, %edx
	andl	$-8, %edx
	movd	%r9d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rdx), %rax
	movq	%rax, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	movl	%esi, %r8d
	andl	$7, %r8d
	cmpq	$56, %rax
	jae	 .L3
	xorl	%eax, %eax
	jmp	 .L4
.L3:
	andq	$-8, %rsi
	xorl	%eax, %eax
nopw	%cs:(%rax,%rax)
	nop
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
	addq	$-8, %rsi
	jne	 .L5
.L4:
	testq	%r8, %r8
	je	 .L6
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%esi, %esi
	nopl	(%rax,%rax)
.L7:
	movdqu	%xmm0, -16(%rax,%rsi)
	movdqu	%xmm0, (%rax,%rsi)
	addq	$32, %rsi
	cmpq	%rsi, %r8
	jne	 .L7
.L6:
	cmpq	%rcx, %rdx
	je	 .L0
	nopl	(%rax)
.L2:
	movl	%r9d, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	jne	 .L2
.L0:
	retq