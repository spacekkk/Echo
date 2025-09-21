	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	0
	.long	4294967294
	.long	4294967292
	.long	4294967290
.LCPI0_1:
	.long	1
	.long	1
	.long	1
	.long	1
.LCPI0_2:
	.long	4294967288
	.long	4294967288
	.long	4294967288
	.long	4294967288
.LCPI0_3:
	.long	4294967280
	.long	4294967280
	.long	4294967280
	.long	4294967280
.LCPI0_4:
	.long	4294967272
	.long	4294967272
	.long	4294967272
	.long	4294967272
.LCPI0_5:
	.long	4294967264
	.long	4294967264
	.long	4294967264
	.long	4294967264
.LCPI0_6:
	.long	4294967256
	.long	4294967256
	.long	4294967256
	.long	4294967256
.LCPI0_7:
	.long	4294967248
	.long	4294967248
	.long	4294967248
	.long	4294967248
.LCPI0_8:
	.long	4294967240
	.long	4294967240
	.long	4294967240
	.long	4294967240
.LCPI0_9:
	.long	4294967232
	.long	4294967232
	.long	4294967232
	.long	4294967232
	.text
	.globl	fact_fact
	.p2align	4, 0x90
	.type	fact_fact,@function
fact_fact:
	movl	$1, %eax
	cmpl	$2, %edi
	jl	.LBB0_12
	xorl	%eax, %eax
	movl	%edi, %ecx
	subl	$3, %ecx
	cmovbl	%eax, %ecx
	addl	$1, %ecx
	movl	$1, %eax
	cmpl	$14, %ecx
	jb	.LBB0_11
	shrl	%ecx
	addl	$1, %ecx
	movl	%ecx, %r8d
	andl	$-8, %r8d
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm6
	paddd	.LCPI0_0(%rip), %xmm6
	leal	-8(%r8), %edx
	movl	%edx, %esi
	shrl	$3, %esi
	addl	$1, %esi
	movl	%esi, %eax
	andl	$3, %eax
	cmpl	$24, %edx
	jae	.LBB0_4
	movdqa	.LCPI0_1(%rip), %xmm1
	movdqa	%xmm1, %xmm2
	jmp	.LBB0_6
.LBB0_4:
	andl	$-4, %esi
	movdqa	.LCPI0_1(%rip), %xmm1
	movdqa	.LCPI0_3(%rip), %xmm9
	movdqa	.LCPI0_4(%rip), %xmm10
	movdqa	.LCPI0_5(%rip), %xmm11
	movdqa	.LCPI0_6(%rip), %xmm12
	movdqa	.LCPI0_7(%rip), %xmm13
	movdqa	.LCPI0_8(%rip), %xmm14
	movdqa	.LCPI0_9(%rip), %xmm15
	movdqa	%xmm1, %xmm2
	.p2align	4, 0x90
.LBB0_5:
	movdqa	%xmm6, %xmm0
	paddd	.LCPI0_2(%rip), %xmm0
	pshufd	$245, %xmm6, %xmm7
	pshufd	$245, %xmm1, %xmm3
	pmuludq	%xmm7, %xmm3
	pmuludq	%xmm6, %xmm1
	pshufd	$245, %xmm2, %xmm7
	pshufd	$245, %xmm0, %xmm4
	pmuludq	%xmm7, %xmm4
	pmuludq	%xmm2, %xmm0
	movdqa	%xmm6, %xmm2
	paddd	%xmm9, %xmm2
	movdqa	%xmm6, %xmm7
	paddd	%xmm10, %xmm7
	pmuludq	%xmm2, %xmm1
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	pmuludq	%xmm7, %xmm0
	pshufd	$245, %xmm7, %xmm3
	pmuludq	%xmm4, %xmm3
	movdqa	%xmm6, %xmm4
	paddd	%xmm11, %xmm4
	movdqa	%xmm6, %xmm7
	paddd	%xmm12, %xmm7
	pshufd	$245, %xmm4, %xmm5
	pmuludq	%xmm2, %xmm5
	pmuludq	%xmm1, %xmm4
	pshufd	$245, %xmm7, %xmm8
	pmuludq	%xmm3, %xmm8
	pmuludq	%xmm0, %xmm7
	movdqa	%xmm6, %xmm0
	paddd	%xmm13, %xmm0
	movdqa	%xmm6, %xmm3
	paddd	%xmm14, %xmm3
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm1
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm5, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	pmuludq	%xmm3, %xmm7
	pshufd	$232, %xmm7, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm8, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm15, %xmm6
	addl	$-4, %esi
	jne	.LBB0_5
.LBB0_6:
	testl	%eax, %eax
	je	.LBB0_9
	movdqa	.LCPI0_2(%rip), %xmm3
	movdqa	.LCPI0_3(%rip), %xmm4
	.p2align	4, 0x90
.LBB0_8:
	movdqa	%xmm6, %xmm0
	paddd	%xmm3, %xmm0
	pshufd	$245, %xmm1, %xmm5
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm6, %xmm7
	pmuludq	%xmm5, %xmm7
	pshufd	$232, %xmm7, %xmm5
	punpckldq	%xmm5, %xmm1
	pshufd	$245, %xmm2, %xmm5
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm5, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm4, %xmm6
	addl	$-1, %eax
	jne	.LBB0_8
.LBB0_9:
	pshufd	$245, %xmm1, %xmm0
	pshufd	$245, %xmm2, %xmm3
	pmuludq	%xmm0, %xmm3
	pmuludq	%xmm1, %xmm2
	pshufd	$238, %xmm2, %xmm0
	pmuludq	%xmm2, %xmm0
	pshufd	$170, %xmm3, %xmm1
	pmuludq	%xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpl	%r8d, %ecx
	je	.LBB0_12
	addl	%r8d, %r8d
	subl	%r8d, %edi
	.p2align	4, 0x90
.LBB0_11:
	imull	%edi, %eax
	leal	-2(%rdi), %ecx
	cmpl	$3, %edi
	movl	%ecx, %edi
	ja	.LBB0_11
.LBB0_12:
	retq
.Lfunc_end0:
	.size	fact_fact, .Lfunc_end0-fact_fact

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
