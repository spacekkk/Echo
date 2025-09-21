	.text
	.file	"ref.c"
	.globl	fourth_in_place
	.p2align	4, 0x90
	.type	fourth_in_place,@function
fourth_in_place:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovgl	%esi, %eax
	jle	.LBB0_11
	cmpl	$8, %eax
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_3:
	movl	%eax, %ecx
	andl	$2147483640, %ecx
	leaq	-8(%rcx), %rdx
	movq	%rdx, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rdx, %rdx
	je	.LBB0_4
	movq	%r8, %rsi
	andq	$-2, %rsi
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB0_6:
	movdqu	(%rdi,%rdx,4), %xmm2
	movdqu	16(%rdi,%rdx,4), %xmm3
	movdqu	32(%rdi,%rdx,4), %xmm1
	movdqu	48(%rdi,%rdx,4), %xmm0
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm4, %xmm4
	pmuludq	%xmm2, %xmm2
	pshufd	$245, %xmm3, %xmm5
	pmuludq	%xmm5, %xmm5
	pmuludq	%xmm3, %xmm3
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm5, %xmm5
	pshufd	$232, %xmm5, %xmm4
	punpckldq	%xmm4, %xmm3
	movdqu	%xmm2, (%rdi,%rdx,4)
	movdqu	%xmm3, 16(%rdi,%rdx,4)
	pshufd	$245, %xmm1, %xmm2
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm1, %xmm1
	pshufd	$245, %xmm0, %xmm3
	pmuludq	%xmm3, %xmm3
	pmuludq	%xmm0, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm0
	movdqu	%xmm1, 32(%rdi,%rdx,4)
	movdqu	%xmm0, 48(%rdi,%rdx,4)
	addq	$16, %rdx
	addq	$-2, %rsi
	jne	.LBB0_6
	testb	$1, %r8b
	je	.LBB0_9
.LBB0_8:
	movdqu	(%rdi,%rdx,4), %xmm0
	movdqu	16(%rdi,%rdx,4), %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm2, %xmm2
	pmuludq	%xmm0, %xmm0
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm3, %xmm3
	pmuludq	%xmm1, %xmm1
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm2, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqu	%xmm0, (%rdi,%rdx,4)
	movdqu	%xmm1, 16(%rdi,%rdx,4)
.LBB0_9:
	cmpq	%rax, %rcx
	je	.LBB0_11
	.p2align	4, 0x90
.LBB0_10:
	movl	(%rdi,%rcx,4), %edx
	imull	%edx, %edx
	imull	%edx, %edx
	movl	%edx, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_10
.LBB0_11:
	retq
.LBB0_4:
	xorl	%edx, %edx
	testb	$1, %r8b
	jne	.LBB0_8
	jmp	.LBB0_9
.Lfunc_end0:
	.size	fourth_in_place, .Lfunc_end0-fourth_in_place

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
