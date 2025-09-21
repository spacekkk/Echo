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
	.globl	eq
	.p2align	4, 0x90
	.type	eq,@function
eq:
	xorl	%r8d, %r8d
	testl	%edx, %edx
	cmovgl	%edx, %r8d
	jle	.LBB0_1
	xorl	%r10d, %r10d
	cmpl	$8, %r8d
	jae	.LBB0_5
	movb	$1, %al
	xorl	%ecx, %ecx
	jmp	.LBB0_4
.LBB0_1:
	movb	$1, %al
	retq
.LBB0_5:
	movl	%r8d, %ecx
	andl	$2147483640, %ecx
	leaq	-8(%rcx), %rax
	movq	%rax, %r9
	shrq	$3, %r9
	addq	$1, %r9
	testq	%rax, %rax
	je	.LBB0_6
	movq	%r9, %rdx
	andq	$-2, %rdx
	movdqa	.LCPI0_0(%rip), %xmm0
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	.p2align	4, 0x90
.LBB0_8:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	32(%rdi,%rax,4), %xmm4
	movdqu	48(%rdi,%rax,4), %xmm5
	movdqu	(%rsi,%rax,4), %xmm6
	pcmpeqd	%xmm2, %xmm6
	movdqu	16(%rsi,%rax,4), %xmm2
	pcmpeqd	%xmm3, %xmm2
	movdqu	32(%rsi,%rax,4), %xmm3
	pcmpeqd	%xmm4, %xmm3
	pand	%xmm6, %xmm3
	packssdw	%xmm3, %xmm3
	movdqu	48(%rsi,%rax,4), %xmm4
	pcmpeqd	%xmm5, %xmm4
	pand	%xmm2, %xmm4
	packssdw	%xmm4, %xmm4
	packsswb	%xmm3, %xmm3
	pand	%xmm3, %xmm0
	packsswb	%xmm4, %xmm4
	pand	%xmm4, %xmm1
	addq	$16, %rax
	addq	$-2, %rdx
	jne	.LBB0_8
	testb	$1, %r9b
	je	.LBB0_11
.LBB0_10:
	movdqu	(%rdi,%rax,4), %xmm2
	movdqu	16(%rdi,%rax,4), %xmm3
	movdqu	(%rsi,%rax,4), %xmm4
	pcmpeqd	%xmm2, %xmm4
	movdqu	16(%rsi,%rax,4), %xmm2
	pcmpeqd	%xmm3, %xmm2
	packssdw	%xmm4, %xmm4
	packsswb	%xmm4, %xmm4
	pand	%xmm4, %xmm0
	packssdw	%xmm2, %xmm2
	packsswb	%xmm2, %xmm2
	pand	%xmm2, %xmm1
.LBB0_11:
	movdqa	.LCPI0_0(%rip), %xmm2
	pcmpeqb	%xmm0, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movd	%xmm2, %eax
	cmpl	$16843009, %eax
	sete	%al
	cmpq	%r8, %rcx
	je	.LBB0_12
	.p2align	4, 0x90
.LBB0_4:
	movl	(%rdi,%rcx,4), %edx
	cmpl	(%rsi,%rcx,4), %edx
	movzbl	%al, %eax
	cmovnel	%r10d, %eax
	addq	$1, %rcx
	cmpq	%rcx, %r8
	jne	.LBB0_4
.LBB0_12:
	andb	$1, %al
	retq
.LBB0_6:
	movdqa	.LCPI0_0(%rip), %xmm0
	xorl	%eax, %eax
	movdqa	%xmm0, %xmm1
	testb	$1, %r9b
	jne	.LBB0_10
	jmp	.LBB0_11
.Lfunc_end0:
	.size	eq, .Lfunc_end0-eq

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
