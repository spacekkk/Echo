	.text
	.file	"ref.c"
	.globl	vfill
	.p2align	4, 0x90
	.type	vfill,@function
vfill:
	xorl	%r9d, %r9d
	testl	%edx, %edx
	cmovgl	%edx, %r9d
	jle	.LBB0_12
	cmpl	$8, %r9d
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_11
.LBB0_3:
	movl	%r9d, %ecx
	andl	$2147483640, %ecx
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rcx), %rax
	movq	%rax, %rdx
	shrq	$3, %rdx
	addq	$1, %rdx
	movl	%edx, %r8d
	andl	$7, %r8d
	cmpq	$56, %rax
	jae	.LBB0_5
	xorl	%eax, %eax
	jmp	.LBB0_7
.LBB0_5:
	andq	$-8, %rdx
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB0_6:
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
	jne	.LBB0_6
.LBB0_7:
	testq	%r8, %r8
	je	.LBB0_10
	leaq	(%rdi,%rax,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_9:
	movdqu	%xmm0, -16(%rax,%rdx)
	movdqu	%xmm0, (%rax,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r8
	jne	.LBB0_9
.LBB0_10:
	cmpq	%r9, %rcx
	je	.LBB0_12
	.p2align	4, 0x90
.LBB0_11:
	movl	%esi, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r9
	jne	.LBB0_11
.LBB0_12:
	retq
.Lfunc_end0:
	.size	vfill, .Lfunc_end0-vfill

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
