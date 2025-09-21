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
	.globl	array_prod
	.p2align	4, 0x90
	.type	array_prod,@function
array_prod:
	xorl	%ecx, %ecx
	testl	%esi, %esi
	cmovgl	%esi, %ecx
	jle	.LBB0_1
	cmpl	$8, %ecx
	jae	.LBB0_4
	movl	$1, %eax
	xorl	%edx, %edx
	jmp	.LBB0_12
.LBB0_1:
	movl	$1, %eax
	retq
.LBB0_4:
	movl	%ecx, %edx
	andl	$2147483640, %edx
	leaq	-8(%rdx), %rsi
	movq	%rsi, %rax
	shrq	$3, %rax
	addq	$1, %rax
	movl	%eax, %r8d
	andl	$3, %r8d
	cmpq	$24, %rsi
	jae	.LBB0_6
	movdqa	.LCPI0_0(%rip), %xmm0
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	jmp	.LBB0_8
.LBB0_6:
	andq	$-4, %rax
	movdqa	.LCPI0_0(%rip), %xmm0
	xorl	%esi, %esi
	movdqa	%xmm0, %xmm1
	.p2align	4, 0x90
.LBB0_7:
	movdqu	(%rdi,%rsi,4), %xmm3
	movdqu	16(%rdi,%rsi,4), %xmm2
	movdqu	32(%rdi,%rsi,4), %xmm4
	movdqu	48(%rdi,%rsi,4), %xmm5
	pshufd	$245, %xmm3, %xmm6
	pshufd	$245, %xmm0, %xmm7
	pmuludq	%xmm6, %xmm7
	pmuludq	%xmm0, %xmm3
	pshufd	$245, %xmm2, %xmm0
	pshufd	$245, %xmm1, %xmm6
	pmuludq	%xmm0, %xmm6
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm4, %xmm3
	pshufd	$245, %xmm4, %xmm0
	pmuludq	%xmm7, %xmm0
	pmuludq	%xmm5, %xmm2
	pshufd	$245, %xmm5, %xmm1
	pmuludq	%xmm6, %xmm1
	movdqu	64(%rdi,%rsi,4), %xmm4
	movdqu	80(%rdi,%rsi,4), %xmm5
	pshufd	$245, %xmm4, %xmm6
	pmuludq	%xmm0, %xmm6
	pmuludq	%xmm4, %xmm3
	pshufd	$245, %xmm5, %xmm4
	pmuludq	%xmm1, %xmm4
	pmuludq	%xmm5, %xmm2
	movdqu	96(%rdi,%rsi,4), %xmm1
	movdqu	112(%rdi,%rsi,4), %xmm5
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm0
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	pmuludq	%xmm5, %xmm2
	pshufd	$232, %xmm2, %xmm1
	pshufd	$245, %xmm5, %xmm2
	pmuludq	%xmm4, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	addq	$32, %rsi
	addq	$-4, %rax
	jne	.LBB0_7
.LBB0_8:
	movdqa	%xmm0, %xmm2
	movdqa	%xmm1, %xmm3
	testq	%r8, %r8
	je	.LBB0_11
	leaq	(%rdi,%rsi,4), %rax
	addq	$16, %rax
	shlq	$5, %r8
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB0_10:
	movdqu	-16(%rax,%rsi), %xmm2
	movdqu	(%rax,%rsi), %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm0
	punpckldq	%xmm0, %xmm3
	addq	$32, %rsi
	movdqa	%xmm2, %xmm0
	movdqa	%xmm3, %xmm1
	cmpq	%rsi, %r8
	jne	.LBB0_10
.LBB0_11:
	pshufd	$245, %xmm2, %xmm0
	pshufd	$245, %xmm3, %xmm1
	pmuludq	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm3
	pshufd	$238, %xmm3, %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$170, %xmm1, %xmm2
	pmuludq	%xmm1, %xmm2
	pmuludq	%xmm0, %xmm2
	movd	%xmm2, %eax
	cmpq	%rcx, %rdx
	je	.LBB0_13
	.p2align	4, 0x90
.LBB0_12:
	imull	(%rdi,%rdx,4), %eax
	addq	$1, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_12
.LBB0_13:
	retq
.Lfunc_end0:
	.size	array_prod, .Lfunc_end0-array_prod

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
