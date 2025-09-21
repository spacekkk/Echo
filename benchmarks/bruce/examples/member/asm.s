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
	.globl	member
	.p2align	4, 0x90
	.type	member,@function
member:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovlel	%eax, %esi
	jle	.LBB0_13
	cmpl	$8, %esi
	jae	.LBB0_3
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_3:
	movl	%esi, %ecx
	andl	$2147483640, %ecx
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	leaq	-8(%rcx), %rax
	movq	%rax, %r8
	shrq	$3, %r8
	addq	$1, %r8
	testq	%rax, %rax
	je	.LBB0_4
	movq	%r8, %r9
	andq	$-2, %r9
	pxor	%xmm4, %xmm4
	xorl	%eax, %eax
	movdqa	.LCPI0_0(%rip), %xmm3
	pxor	%xmm5, %xmm5
	.p2align	4, 0x90
.LBB0_6:
	movdqu	(%rdi,%rax,4), %xmm6
	movdqu	16(%rdi,%rax,4), %xmm7
	movdqu	32(%rdi,%rax,4), %xmm1
	movdqu	48(%rdi,%rax,4), %xmm2
	pcmpeqd	%xmm0, %xmm6
	pcmpeqd	%xmm0, %xmm7
	pcmpeqd	%xmm0, %xmm1
	por	%xmm6, %xmm1
	packssdw	%xmm1, %xmm1
	pcmpeqd	%xmm0, %xmm2
	por	%xmm7, %xmm2
	packssdw	%xmm2, %xmm2
	packsswb	%xmm1, %xmm1
	movdqa	%xmm1, %xmm6
	pandn	%xmm4, %xmm6
	pand	%xmm3, %xmm1
	por	%xmm6, %xmm1
	packsswb	%xmm2, %xmm2
	movdqa	%xmm2, %xmm4
	pandn	%xmm5, %xmm4
	pand	%xmm3, %xmm2
	por	%xmm4, %xmm2
	addq	$16, %rax
	movdqa	%xmm1, %xmm4
	movdqa	%xmm2, %xmm5
	addq	$-2, %r9
	jne	.LBB0_6
	testb	$1, %r8b
	je	.LBB0_9
.LBB0_8:
	movdqu	(%rdi,%rax,4), %xmm3
	movdqu	16(%rdi,%rax,4), %xmm4
	pcmpeqd	%xmm0, %xmm3
	packssdw	%xmm3, %xmm3
	packsswb	%xmm3, %xmm3
	pcmpeqd	%xmm0, %xmm4
	packssdw	%xmm4, %xmm4
	packsswb	%xmm4, %xmm4
	movdqa	%xmm3, %xmm0
	pandn	%xmm1, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	pand	%xmm1, %xmm3
	por	%xmm0, %xmm3
	movdqa	%xmm4, %xmm0
	pandn	%xmm2, %xmm0
	pand	%xmm1, %xmm4
	por	%xmm0, %xmm4
	movdqa	%xmm3, %xmm1
	movdqa	%xmm4, %xmm2
.LBB0_9:
	pxor	%xmm0, %xmm0
	pcmpeqb	%xmm1, %xmm0
	pand	%xmm0, %xmm2
	pandn	%xmm1, %xmm0
	por	%xmm2, %xmm0
	movd	%xmm0, %eax
	testl	%eax, %eax
	setne	%al
	cmpq	%rsi, %rcx
	je	.LBB0_12
.LBB0_10:
	movl	$1, %r8d
	.p2align	4, 0x90
.LBB0_11:
	cmpl	%edx, (%rdi,%rcx,4)
	movzbl	%al, %eax
	cmovel	%r8d, %eax
	addq	$1, %rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_11
.LBB0_12:
	andb	$1, %al
.LBB0_13:
	retq
.LBB0_4:
	pxor	%xmm1, %xmm1
	xorl	%eax, %eax
	pxor	%xmm2, %xmm2
	testb	$1, %r8b
	jne	.LBB0_8
	jmp	.LBB0_9
.Lfunc_end0:
	.size	member, .Lfunc_end0-member

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
