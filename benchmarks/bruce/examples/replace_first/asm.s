	.text
	.file	"ref.c"
	.globl	replace_first
	.p2align	4, 0x90
	.type	replace_first,@function
replace_first:
	testl	%esi, %esi
	js	.LBB0_13
	je	.LBB0_13
	movl	(%rdi), %r9d
	movl	%esi, %ecx
	cmpl	$8, %esi
	jae	.LBB0_4
	xorl	%edx, %edx
	jmp	.LBB0_12
.LBB0_4:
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
	jae	.LBB0_6
	xorl	%eax, %eax
	jmp	.LBB0_8
.LBB0_6:
	andq	$-8, %rsi
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_7:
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
	jne	.LBB0_7
.LBB0_8:
	testq	%r8, %r8
	je	.LBB0_11
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB0_10:
	movdqu	%xmm0, -16(%rax,%rsi)
	movdqu	%xmm0, (%rax,%rsi)
	addq	$32, %rsi
	cmpq	%rsi, %r8
	jne	.LBB0_10
.LBB0_11:
	cmpq	%rcx, %rdx
	je	.LBB0_13
	.p2align	4, 0x90
.LBB0_12:
	movl	%r9d, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_12
.LBB0_13:
	retq
.Lfunc_end0:
	.size	replace_first, .Lfunc_end0-replace_first

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
