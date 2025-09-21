	.text
	.file	"ref.c"
	.globl	muleq_sca
	.p2align	4, 0x90
	.type	muleq_sca,@function
muleq_sca:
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
	pshufd	$245, %xmm0, %xmm1
	testq	%rax, %rax
	je	.LBB0_4
	movq	%r8, %rax
	andq	$-2, %rax
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_6:
	movdqu	(%rdi,%rdx,4), %xmm3
	movdqu	16(%rdi,%rdx,4), %xmm4
	movdqu	32(%rdi,%rdx,4), %xmm5
	movdqu	48(%rdi,%rdx,4), %xmm2
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm3
	pshufd	$245, %xmm4, %xmm6
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm4
	movdqu	%xmm3, (%rdi,%rdx,4)
	movdqu	%xmm4, 16(%rdi,%rdx,4)
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	movdqu	%xmm4, 32(%rdi,%rdx,4)
	movdqu	%xmm2, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rax
	jne	.LBB0_6
	testb	$1, %r8b
	je	.LBB0_9
.LBB0_8:
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm0, 16(%rdi,%rdx,4)
.LBB0_9:
	cmpq	%r9, %rcx
	je	.LBB0_11
	.p2align	4, 0x90
.LBB0_10:
	movl	(%rdi,%rcx,4), %eax
	imull	%esi, %eax
	movl	%eax, (%rdi,%rcx,4)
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
	.size	muleq_sca, .Lfunc_end0-muleq_sca

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
