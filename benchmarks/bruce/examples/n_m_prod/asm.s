	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	0
	.long	1
	.long	2
	.long	3
.LCPI0_1:
	.long	1
	.long	1
	.long	1
	.long	1
.LCPI0_2:
	.long	4
	.long	4
	.long	4
	.long	4
.LCPI0_3:
	.long	8
	.long	8
	.long	8
	.long	8
.LCPI0_4:
	.long	12
	.long	12
	.long	12
	.long	12
.LCPI0_5:
	.long	16
	.long	16
	.long	16
	.long	16
.LCPI0_6:
	.long	20
	.long	20
	.long	20
	.long	20
.LCPI0_7:
	.long	24
	.long	24
	.long	24
	.long	24
.LCPI0_8:
	.long	28
	.long	28
	.long	28
	.long	28
.LCPI0_9:
	.long	32
	.long	32
	.long	32
	.long	32
	.text
	.globl	n_m_prod
	.p2align	4, 0x90
	.type	n_m_prod,@function
n_m_prod:
	movl	$1, %eax
	movl	%esi, %r9d
	subl	%edi, %r9d
	jle	.LBB0_12
	movl	$1, %eax
	cmpl	$8, %r9d
	jb	.LBB0_11
	movl	%r9d, %r8d
	andl	$-8, %r8d
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm6
	paddd	.LCPI0_0(%rip), %xmm6
	leal	-8(%r8), %ecx
	movl	%ecx, %eax
	shrl	$3, %eax
	addl	$1, %eax
	movl	%eax, %edx
	andl	$3, %edx
	cmpl	$24, %ecx
	jae	.LBB0_4
	movdqa	.LCPI0_1(%rip), %xmm1
	movdqa	%xmm1, %xmm4
	jmp	.LBB0_6
.LBB0_4:
	andl	$-4, %eax
	movdqa	.LCPI0_1(%rip), %xmm1
	movdqa	.LCPI0_3(%rip), %xmm9
	movdqa	.LCPI0_4(%rip), %xmm10
	movdqa	.LCPI0_5(%rip), %xmm11
	movdqa	.LCPI0_6(%rip), %xmm12
	movdqa	.LCPI0_7(%rip), %xmm13
	movdqa	.LCPI0_8(%rip), %xmm14
	movdqa	.LCPI0_9(%rip), %xmm15
	movdqa	%xmm1, %xmm4
	.p2align	4, 0x90
.LBB0_5:
	movdqa	%xmm6, %xmm0
	paddd	.LCPI0_2(%rip), %xmm0
	pshufd	$245, %xmm1, %xmm5
	pshufd	$245, %xmm6, %xmm7
	pmuludq	%xmm5, %xmm7
	pmuludq	%xmm6, %xmm1
	pshufd	$245, %xmm4, %xmm5
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm5, %xmm2
	pmuludq	%xmm4, %xmm0
	movdqa	%xmm6, %xmm4
	paddd	%xmm9, %xmm4
	movdqa	%xmm6, %xmm5
	paddd	%xmm10, %xmm5
	pmuludq	%xmm4, %xmm1
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm7, %xmm4
	pmuludq	%xmm5, %xmm0
	pshufd	$245, %xmm5, %xmm5
	pmuludq	%xmm2, %xmm5
	movdqa	%xmm6, %xmm2
	paddd	%xmm11, %xmm2
	movdqa	%xmm6, %xmm7
	paddd	%xmm12, %xmm7
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm4, %xmm3
	pmuludq	%xmm1, %xmm2
	pshufd	$245, %xmm7, %xmm8
	pmuludq	%xmm5, %xmm8
	pmuludq	%xmm0, %xmm7
	movdqa	%xmm6, %xmm0
	paddd	%xmm13, %xmm0
	movdqa	%xmm6, %xmm5
	paddd	%xmm14, %xmm5
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm1
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	pmuludq	%xmm5, %xmm7
	pshufd	$232, %xmm7, %xmm4
	pshufd	$245, %xmm5, %xmm0
	pmuludq	%xmm8, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	paddd	%xmm15, %xmm6
	addl	$-4, %eax
	jne	.LBB0_5
.LBB0_6:
	movdqa	%xmm1, %xmm5
	movdqa	%xmm4, %xmm0
	testl	%edx, %edx
	je	.LBB0_9
	movdqa	.LCPI0_2(%rip), %xmm2
	movdqa	.LCPI0_3(%rip), %xmm3
	.p2align	4, 0x90
.LBB0_8:
	movdqa	%xmm6, %xmm0
	paddd	%xmm2, %xmm0
	movdqa	%xmm6, %xmm5
	pmuludq	%xmm1, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pshufd	$245, %xmm1, %xmm1
	pshufd	$245, %xmm6, %xmm7
	pmuludq	%xmm1, %xmm7
	pshufd	$232, %xmm7, %xmm1
	punpckldq	%xmm1, %xmm5
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm3, %xmm6
	movdqa	%xmm5, %xmm1
	movdqa	%xmm0, %xmm4
	addl	$-1, %edx
	jne	.LBB0_8
.LBB0_9:
	pshufd	$245, %xmm5, %xmm1
	pshufd	$245, %xmm0, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm5, %xmm0
	pshufd	$238, %xmm0, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$170, %xmm2, %xmm0
	pmuludq	%xmm2, %xmm0
	pmuludq	%xmm1, %xmm0
	movd	%xmm0, %eax
	cmpl	%r8d, %r9d
	je	.LBB0_12
	addl	%edi, %r8d
	movl	%r8d, %edi
	.p2align	4, 0x90
.LBB0_11:
	imull	%edi, %eax
	addl	$1, %edi
	cmpl	%edi, %esi
	jne	.LBB0_11
.LBB0_12:
	retq
.Lfunc_end0:
	.size	n_m_prod, .Lfunc_end0-n_m_prod

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
