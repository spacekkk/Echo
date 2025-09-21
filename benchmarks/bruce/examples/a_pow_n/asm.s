	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	1
	.long	1
	.long	1
	.long	1
	.text
	.globl	a_pow_n
	.p2align	4, 0x90
	.type	a_pow_n,@function
a_pow_n:
	xorl	%r8d, %r8d
	testl	%esi, %esi
	cmovlel	%r8d, %esi
	movl	$1, %eax
	jle	.LBB0_11
	cmpl	$8, %esi
	jb	.LBB0_9
	movl	%esi, %r8d
	andl	$2147483640, %r8d
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leal	-8(%r8), %ecx
	movl	%ecx, %edx
	shrl	$3, %edx
	addl	$1, %edx
	movl	%edx, %eax
	andl	$7, %eax
	pshufd	$245, %xmm0, %xmm2
	cmpl	$56, %ecx
	jae	.LBB0_4
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	%xmm1, %xmm3
	jmp	.LBB0_6
.LBB0_4:
	andl	$-8, %edx
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	%xmm1, %xmm3
	.p2align	4, 0x90
.LBB0_5:
	pshufd	$245, %xmm1, %xmm5
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm4
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm1
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	addl	$-8, %edx
	jne	.LBB0_5
.LBB0_6:
	testl	%eax, %eax
	je	.LBB0_8
	.p2align	4, 0x90
.LBB0_7:
	pshufd	$245, %xmm1, %xmm4
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm1
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	addl	$-1, %eax
	jne	.LBB0_7
.LBB0_8:
	pshufd	$245, %xmm1, %xmm0
	pshufd	$245, %xmm3, %xmm2
	pmuludq	%xmm0, %xmm2
	pmuludq	%xmm1, %xmm3
	pshufd	$238, %xmm3, %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$170, %xmm2, %xmm1
	pmuludq	%xmm2, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%r8d, %esi
	je	.LBB0_11
.LBB0_9:
	subl	%r8d, %esi
	.p2align	4, 0x90
.LBB0_10:
	imull	%edi, %eax
	addl	$-1, %esi
	jne	.LBB0_10
.LBB0_11:
	retq
.Lfunc_end0:
	.size	a_pow_n, .Lfunc_end0-a_pow_n

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
