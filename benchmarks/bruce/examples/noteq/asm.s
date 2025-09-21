	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	noteq
	.p2align	4, 0x90
	.type	noteq,@function
noteq:
	xorl	%eax, %eax
	testl	%edx, %edx
	cmovlel	%eax, %edx
	jle	.LBB0_13
	cmpl	$8, %edx
	jae	.LBB0_3
	xorl	%eax, %eax
	xorl	%r10d, %r10d
	jmp	.LBB0_10
.LBB0_3:
	movl	%edx, %r10d
	andl	$2147483640, %r10d
	leaq	-8(%r10), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	.LBB0_4
	movq	%r8, %r9
	andq	$-2, %r9
	pxor	%xmm3, %xmm3
	xorl	%eax, %eax
	movdqa	.LCPI0_0(%rip), %xmm8
	pxor	%xmm4, %xmm4
	.p2align	4, 0x90
.LBB0_6:
	movdqu	(%rdi,%rax,4), %xmm0
	movdqu	16(%rdi,%rax,4), %xmm1
	movdqu	32(%rdi,%rax,4), %xmm5
	movdqu	48(%rdi,%rax,4), %xmm6
	movdqu	(%rsi,%rax,4), %xmm7
	pcmpeqd	%xmm0, %xmm7
	movdqu	16(%rsi,%rax,4), %xmm2
	pcmpeqd	%xmm1, %xmm2
	movdqu	32(%rsi,%rax,4), %xmm0
	pcmpeqd	%xmm5, %xmm0
	por	%xmm7, %xmm0
	packssdw	%xmm0, %xmm0
	movdqu	48(%rsi,%rax,4), %xmm1
	pcmpeqd	%xmm6, %xmm1
	por	%xmm2, %xmm1
	packssdw	%xmm1, %xmm1
	packsswb	%xmm0, %xmm0
	movdqa	%xmm0, %xmm2
	pandn	%xmm3, %xmm2
	pand	%xmm8, %xmm0
	por	%xmm2, %xmm0
	packsswb	%xmm1, %xmm1
	movdqa	%xmm1, %xmm2
	pandn	%xmm4, %xmm2
	pand	%xmm8, %xmm1
	por	%xmm2, %xmm1
	addq	$16, %rax
	movdqa	%xmm0, %xmm3
	movdqa	%xmm1, %xmm4
	addq	$-2, %r9
	jne	.LBB0_6
	testb	$1, %r8b
	je	.LBB0_9
.LBB0_8:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	(%rsi,%rax,4), %xmm4
	pcmpeqd	%xmm2, %xmm4
	movdqu	16(%rsi,%rax,4), %xmm2
	pcmpeqd	%xmm3, %xmm2
	packssdw	%xmm4, %xmm4
	packsswb	%xmm4, %xmm4
	packssdw	%xmm2, %xmm2
	packsswb	%xmm2, %xmm2
	movdqa	%xmm4, %xmm3
	pandn	%xmm0, %xmm3
	movdqa	.LCPI0_0(%rip), %xmm0
	pand	%xmm0, %xmm4
	por	%xmm3, %xmm4
	movdqa	%xmm2, %xmm3
	pandn	%xmm1, %xmm3
	pand	%xmm0, %xmm2
	por	%xmm3, %xmm2
	movdqa	%xmm4, %xmm0
	movdqa	%xmm2, %xmm1
.LBB0_9:
	pxor	%xmm2, %xmm2
	pcmpeqb	%xmm0, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	testl	%eax, %eax
	setne	%al
	cmpq	%rdx, %r10
	je	.LBB0_12
.LBB0_10:
	movl	$1, %r8d
	.p2align	4, 0x90
.LBB0_11:
	movl	(%rdi,%r10,4), %ecx
	cmpl	(%rsi,%r10,4), %ecx
	movzbl	%al, %eax
	cmovel	%r8d, %eax
	addq	$1, %r10
	cmpq	%r10, %rdx
	jne	.LBB0_11
.LBB0_12:
	andb	$1, %al
.LBB0_13:
	retq
.LBB0_4:
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	pxor	%xmm1, %xmm1
	testb	$1, %r8b
	jne	.LBB0_8
	jmp	.LBB0_9
.Lfunc_end0:
	.size	noteq, .Lfunc_end0-noteq

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
