	.text
	.file	"ref.c"
	.globl	binary_mul_sum
	.p2align	4, 0x90
	.type	binary_mul_sum,@function
binary_mul_sum:
	xorl	%eax, %eax
	testl	%edx, %edx
	cmovlel	%eax, %edx
	jle	.LBB0_13
	cmpl	$8, %edx
	jb	.LBB0_2
	leaq	(%rdi,%rdx,4), %rax
	cmpq	%rsi, %rax
	jbe	.LBB0_5
	leaq	(%rsi,%rdx,4), %rax
	cmpq	%rdi, %rax
	jbe	.LBB0_5
.LBB0_2:
	xorl	%r8d, %r8d
	xorl	%r10d, %r10d
.LBB0_8:
	movq	%r10, %r9
	notq	%r9
	testb	$1, %dl
	jne	.LBB0_10
	addq	%rdx, %r9
	jne	.LBB0_12
	jmp	.LBB0_13
.LBB0_10:
	movl	(%rsi,%r10,4), %eax
	addl	(%rdi,%r10,4), %eax
	movl	%eax, (%rsi,%r10,4)
	imull	(%rdi,%r10,4), %eax
	addl	%r8d, %eax
	orq	$1, %r10
	movl	%eax, %r8d
	addq	%rdx, %r9
	je	.LBB0_13
	.p2align	4, 0x90
.LBB0_12:
	movl	(%rsi,%r10,4), %ecx
	movl	4(%rsi,%r10,4), %eax
	addl	(%rdi,%r10,4), %ecx
	movl	%ecx, (%rsi,%r10,4)
	imull	(%rdi,%r10,4), %ecx
	addl	4(%rdi,%r10,4), %eax
	movl	%eax, 4(%rsi,%r10,4)
	imull	4(%rdi,%r10,4), %eax
	addl	%r8d, %ecx
	addl	%ecx, %eax
	addq	$2, %r10
	movl	%eax, %r8d
	cmpq	%r10, %rdx
	jne	.LBB0_12
	jmp	.LBB0_13
.LBB0_5:
	movl	%edx, %r10d
	andl	$2147483640, %r10d
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	pxor	%xmm1, %xmm1
	.p2align	4, 0x90
.LBB0_6:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	(%rsi,%rax,4), %xmm4
	paddd	%xmm2, %xmm4
	movdqu	16(%rsi,%rax,4), %xmm2
	paddd	%xmm3, %xmm2
	movdqu	%xmm4, (%rsi,%rax,4)
	movdqu	%xmm2, 16(%rsi,%rax,4)
	movdqu	(%rdi,%rax,4), %xmm3
	movdqu	16(%rdi,%rax,4), %xmm5
	pshufd	$245, %xmm3, %xmm6
	pmuludq	%xmm4, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm6, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	paddd	%xmm3, %xmm0
	pshufd	$245, %xmm5, %xmm3
	pmuludq	%xmm2, %xmm5
	pshufd	$232, %xmm5, %xmm4
	pshufd	$245, %xmm2, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	paddd	%xmm4, %xmm1
	addq	$8, %rax
	cmpq	%rax, %r10
	jne	.LBB0_6
	paddd	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0
	paddd	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddd	%xmm0, %xmm1
	movd	%xmm1, %r8d
	movl	%r8d, %eax
	cmpq	%rdx, %r10
	jne	.LBB0_8
.LBB0_13:
	retq
.Lfunc_end0:
	.size	binary_mul_sum, .Lfunc_end0-binary_mul_sum

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
