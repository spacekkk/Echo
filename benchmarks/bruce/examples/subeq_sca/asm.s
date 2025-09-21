	.text
	.file	"ref.c"
	.globl	subeq_sca
	.p2align	4, 0x90
	.type	subeq_sca,@function
subeq_sca:
	xorl	%r9d, %r9d
	testl	%edx, %edx
	cmovgl	%edx, %r9d
	jle	.LBB0_11
	cmpl	$8, %r9d
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_3:
	movl	%r9d, %ecx
	andl	$2147483640, %ecx
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	.LBB0_4
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_6:
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	movdqu	32(%rdi,%rdx,4), %xmm3
	movdqu	48(%rdi,%rdx,4), %xmm4
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
	psubd	%xmm0, %xmm3
	psubd	%xmm0, %xmm4
	movdqu	%xmm3, 32(%rdi,%rdx,4)
	movdqu	%xmm4, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	.LBB0_6
	testb	$1, %r8b
	je	.LBB0_9
.LBB0_8:
	movdqu	(%rdi,%rdx,4), %xmm1
	movdqu	16(%rdi,%rdx,4), %xmm2
	psubd	%xmm0, %xmm1
	psubd	%xmm0, %xmm2
	movdqu	%xmm1, (%rdi,%rdx,4)
	movdqu	%xmm2, 16(%rdi,%rdx,4)
.LBB0_9:
	cmpq	%r9, %rcx
	je	.LBB0_11
	.p2align	4, 0x90
.LBB0_10:
	subl	%esi, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %r9
	jne	.LBB0_10
.LBB0_11:
	retq
.LBB0_4:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	.LBB0_8
	jmp	.LBB0_9
.Lfunc_end0:
	.size	subeq_sca, .Lfunc_end0-subeq_sca

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
