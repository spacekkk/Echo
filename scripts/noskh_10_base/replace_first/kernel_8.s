replace_first:
	.cfi_startproc
	testq	%rsi, %rsi
	je	 .L0
	movl	(%rdi), %r9d
	movq	%rsi, %rcx
	andq	$-8, %rcx
	je	 .L1
	leaq	-1(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	movd	%r9d, %xmm0
	cmpq	$7, %rax
	jne	 .L2
	xorl	%edx, %edx
	jmp	 .L3
.L2:
	movq	%r8, %rax
	andq	$-2, %rax
	pshufd	$0, %xmm0, %xmm1
	xorl	%edx, %edx
nopw	%cs:(%rax,%rax)
	nop
.L4:
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm1, 16(%rdi,%rdx,4)
	movdqu	%xmm1, 32(%rdi,%rdx,4)
	movdqu	%xmm1, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	 .L4
.L3:
	testb	$1, %r8b
	je	 .L1
	pshufd	$0, %xmm0, %xmm0
	movdqu	%xmm0, (%rdi,%rdx,4)
	shlq	$2, %rdx
	orq	$16, %rdx
	movdqu	%xmm0, (%rdi,%rdx)
	jmp	 .L1
.L5:
	movl	%r9d, (%rdi,%rcx,4)
	addq	$1, %rcx
.L1:
	cmpq	%rsi, %rcx
	jb	 .L5
.L0:
	retq