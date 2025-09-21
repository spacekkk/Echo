	.text
	.file	"ref.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4
.LCPI0_0:
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2
.LCPI0_1:
	.long	0x3f800000
	.text
	.globl	vrecip
	.p2align	4, 0x90
	.type	vrecip,@function
vrecip:
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovgl	%esi, %eax
	jle	.LBB0_12
	cmpl	$4, %eax
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_3:
	movl	%eax, %ecx
	andl	$2147483644, %ecx
	leaq	-4(%rcx), %rdx
	movq	%rdx, %r8
	shrq	$2, %r8
	addq	$1, %r8
	testq	%rdx, %rdx
	je	.LBB0_4
	movq	%r8, %rdx
	andq	$-2, %rdx
	xorl	%esi, %esi
	movaps	.LCPI0_0(%rip), %xmm0
	.p2align	4, 0x90
.LBB0_6:
	movups	(%rdi,%rsi,4), %xmm1
	movups	16(%rdi,%rsi,4), %xmm2
	movaps	%xmm0, %xmm3
	divps	%xmm1, %xmm3
	movups	%xmm3, (%rdi,%rsi,4)
	movaps	%xmm0, %xmm1
	divps	%xmm2, %xmm1
	movups	%xmm1, 16(%rdi,%rsi,4)
	addq	$8, %rsi
	addq	$-2, %rdx
	jne	.LBB0_6
	testb	$1, %r8b
	je	.LBB0_9
.LBB0_8:
	movups	(%rdi,%rsi,4), %xmm0
	movaps	.LCPI0_0(%rip), %xmm1
	divps	%xmm0, %xmm1
	movups	%xmm1, (%rdi,%rsi,4)
.LBB0_9:
	cmpq	%rax, %rcx
	je	.LBB0_12
.LBB0_10:
	movss	.LCPI0_1(%rip), %xmm0
	.p2align	4, 0x90
.LBB0_11:
	movaps	%xmm0, %xmm1
	divss	(%rdi,%rcx,4), %xmm1
	movss	%xmm1, (%rdi,%rcx,4)
	addq	$1, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_11
.LBB0_12:
	retq
.LBB0_4:
	xorl	%esi, %esi
	testb	$1, %r8b
	jne	.LBB0_8
	jmp	.LBB0_9
.Lfunc_end0:
	.size	vrecip, .Lfunc_end0-vrecip

	.ident	"Ubuntu clang version 14.0.0-1ubuntu1.1"
	.section	".note.GNU-stack","",@progbits
	.addrsig
