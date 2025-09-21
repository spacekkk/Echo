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
	.long	4294967295
	.long	0
	.long	1
	.long	2
.LCPI0_2:
	.quad	4
	.quad	4
.LCPI0_3:
	.long	4
	.long	4
	.long	4
	.long	4
.LCPI0_4:
	.quad	8
	.quad	8
.LCPI0_5:
	.long	8
	.long	8
	.long	8
	.long	8
	.text
	.globl	triangle_sum
	.p2align	4, 0x90
	.type	triangle_sum,@function
triangle_sum:
	xorl	%eax, %eax
	cmpl	$2, %edi
	jl	.LBB0_8
	addl	$-2, %edi
	cmpl	$7, %edi
	jae	.LBB0_3
	movl	$-1, %ecx
	xorl	%eax, %eax
	xorl	%edx, %edx
	jmp	.LBB0_6
.LBB0_3:
	pushq	%r14
	pushq	%rbx
	leaq	1(%rdi), %r8
	movq	%r8, %rdx
	andq	$-8, %rdx
	leal	-1(%rdx), %ecx
	movl	$3, %r11d
	movl	$2, %r14d
	movl	$1, %eax
	movdqa	.LCPI0_0(%rip), %xmm13
	movdqa	.LCPI0_1(%rip), %xmm14
	pxor	%xmm12, %xmm12
	xorl	%r10d, %r10d
	movabsq	$8589934591, %r9
	movdqa	.LCPI0_5(%rip), %xmm11
	pxor	%xmm15, %xmm15
	pxor	%xmm5, %xmm5
	xorl	%ebx, %ebx
	movdqa	.LCPI0_2(%rip), %xmm9
	movdqa	.LCPI0_3(%rip), %xmm10
	.p2align	4, 0x90
.LBB0_4:
	movq	%rbx, %xmm0
	movq	%rax, %xmm1
	punpcklqdq	%xmm1, %xmm0
	movq	%r14, %xmm8
	movq	%r11, %xmm1
	punpcklqdq	%xmm1, %xmm8
	movdqa	%xmm8, %xmm6
	paddq	%xmm9, %xmm6
	movdqa	%xmm14, %xmm1
	paddd	%xmm10, %xmm1
	movdqa	%xmm14, %xmm7
	punpckldq	%xmm12, %xmm7
	movdqa	%xmm14, %xmm4
	punpckhdq	%xmm12, %xmm4
	movdqa	%xmm8, %xmm2
	pmuludq	%xmm4, %xmm2
	movdqa	%xmm8, %xmm3
	psrlq	$32, %xmm3
	pmuludq	%xmm4, %xmm3
	psllq	$32, %xmm3
	paddq	%xmm2, %xmm3
	movdqa	%xmm0, %xmm2
	pmuludq	%xmm7, %xmm2
	movdqa	%xmm0, %xmm4
	psrlq	$32, %xmm4
	pmuludq	%xmm7, %xmm4
	movdqa	%xmm1, %xmm7
	punpckhdq	%xmm12, %xmm1
	psllq	$32, %xmm4
	paddq	%xmm2, %xmm4
	movdqa	%xmm6, %xmm2
	pmuludq	%xmm1, %xmm2
	psrlq	$32, %xmm6
	pmuludq	%xmm1, %xmm6
	movdqa	%xmm0, %xmm1
	paddq	%xmm9, %xmm1
	punpckldq	%xmm12, %xmm7
	psllq	$32, %xmm6
	paddq	%xmm2, %xmm6
	movdqa	%xmm1, %xmm2
	pmuludq	%xmm7, %xmm2
	psrlq	$32, %xmm1
	pmuludq	%xmm7, %xmm1
	psllq	$32, %xmm1
	paddq	%xmm2, %xmm1
	psrlq	$1, %xmm4
	psrlq	$1, %xmm3
	shufps	$136, %xmm3, %xmm4
	psrlq	$1, %xmm1
	psrlq	$1, %xmm6
	shufps	$136, %xmm6, %xmm1
	paddd	%xmm13, %xmm15
	paddd	%xmm4, %xmm15
	paddd	%xmm13, %xmm5
	paddd	%xmm10, %xmm5
	paddd	%xmm1, %xmm5
	movdqa	.LCPI0_4(%rip), %xmm1
	paddq	%xmm1, %xmm0
	movq	%xmm0, %rbx
	pshufd	$238, %xmm0, %xmm0
	movq	%xmm0, %rax
	paddq	%xmm1, %xmm8
	movq	%xmm8, %r14
	pshufd	$238, %xmm8, %xmm0
	movq	%xmm0, %r11
	addq	$8, %r10
	movq	%r10, %rsi
	andq	%r9, %rsi
	paddd	%xmm11, %xmm14
	paddd	%xmm11, %xmm13
	cmpq	%rdx, %rsi
	jne	.LBB0_4
	paddd	%xmm15, %xmm5
	pshufd	$238, %xmm5, %xmm0
	paddd	%xmm5, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %eax
	cmpq	%rdx, %r8
	popq	%rbx
	popq	%r14
	je	.LBB0_8
.LBB0_6:
	movl	%eax, %esi
	.p2align	4, 0x90
.LBB0_7:
	movl	%ecx, %eax
	imulq	%rdx, %rax
	shrq	%rax
	addl	%edx, %esi
	addl	%esi, %eax
	addq	$1, %rdx
	addl	$1, %ecx
	movl	%eax, %esi
	cmpl	%ecx, %edi
	jne	.LBB0_7
.LBB0_8:
	retq
.Lfunc_end0:
	.size	triangle_sum, .Lfunc_end0-triangle_sum

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
