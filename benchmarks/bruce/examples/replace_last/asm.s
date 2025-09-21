	.text
	.file	"ref.c"
	.globl	replace_last
	.p2align	4, 0x90
	.type	replace_last,@function
replace_last:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovgl	%esi, %eax
	jle	.LBB0_12
	movl	-4(%rdi,%rax,4), %r9d
	cmpl	$8, %eax
	jae	.LBB0_3
	xorl	%edx, %edx
	jmp	.LBB0_11
.LBB0_3:
	movl	%eax, %edx
	andl	$2147483640, %edx
	movd	%r9d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rdx), %rcx
	movq	%rcx, %rsi
	shrq	$3, %rsi
	addq	$1, %rsi
	movl	%esi, %r8d
	andl	$7, %r8d
	cmpq	$56, %rcx
	jae	.LBB0_5
	xorl	%ecx, %ecx
	jmp	.LBB0_7
.LBB0_5:
	andq	$-8, %rsi
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB0_6:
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
	addq	$-8, %rsi
	jne	.LBB0_6
.LBB0_7:
	testq	%r8, %r8
	je	.LBB0_10
	leaq	(%rdi,%rcx,4), %rcx
	addq	$16, %rcx
	shlq	$5, %r8
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB0_9:
	movdqu	%xmm0, -16(%rcx,%rsi)
	movdqu	%xmm0, (%rcx,%rsi)
	addq	$32, %rsi
	cmpq	%rsi, %r8
	jne	.LBB0_9
.LBB0_10:
	cmpq	%rax, %rdx
	je	.LBB0_12
	.p2align	4, 0x90
.LBB0_11:
	movl	%r9d, (%rdi,%rdx,4)
	addq	$1, %rdx
	cmpq	%rdx, %rax
	jne	.LBB0_11
.LBB0_12:
	retq
.Lfunc_end0:
	.size	replace_last, .Lfunc_end0-replace_last

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
