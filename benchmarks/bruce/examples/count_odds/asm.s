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
	.globl	count_odds
	.p2align	4, 0x90
	.type	count_odds,@function
count_odds:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovlel	%eax, %esi
	jle	.LBB0_7
	cmpl	$8, %esi
	jae	.LBB0_3
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	jmp	.LBB0_6
.LBB0_3:
	movl	%esi, %r8d
	andl	$2147483640, %r8d
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	movdqa	.LCPI0_0(%rip), %xmm2
	pxor	%xmm1, %xmm1
	.p2align	4, 0x90
.LBB0_4:
	movdqu	(%rdi,%rax,4), %xmm3
	movdqu	16(%rdi,%rax,4), %xmm4
	movdqa	%xmm3, %xmm5
	psrld	$31, %xmm5
	paddd	%xmm3, %xmm5
	psrad	$1, %xmm5
	paddd	%xmm5, %xmm5
	psubd	%xmm5, %xmm3
	movdqa	%xmm4, %xmm5
	psrld	$31, %xmm5
	paddd	%xmm4, %xmm5
	psrad	$1, %xmm5
	paddd	%xmm5, %xmm5
	psubd	%xmm5, %xmm4
	pcmpeqd	%xmm2, %xmm3
	psubd	%xmm3, %xmm0
	pcmpeqd	%xmm2, %xmm4
	psubd	%xmm4, %xmm1
	addq	$8, %rax
	cmpq	%rax, %r8
	jne	.LBB0_4
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%rsi, %r8
	je	.LBB0_7
	.p2align	4, 0x90
.LBB0_6:
	movl	(%rdi,%r8,4), %ecx
	movl	%ecx, %edx
	shrl	$31, %edx
	addl	%ecx, %edx
	andl	$-2, %edx
	subl	%edx, %ecx
	xorl	%edx, %edx
	cmpl	$1, %ecx
	sete	%dl
	addl	%edx, %eax
	addq	$1, %r8
	cmpq	%r8, %rsi
	jne	.LBB0_6
.LBB0_7:
	retq
.Lfunc_end0:
	.size	count_odds, .Lfunc_end0-count_odds

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
